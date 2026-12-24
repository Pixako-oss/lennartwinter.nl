%include "website.inc"

%define STATE_SIZE 32
%define STATE_LENGTH STATE_SIZE * 2
%define STATE_SECONDS 600

action login_start
action login_callback
action logout

string state_cookie, "login_state"
string state_parameter, "state"
string code_parameter, "code"
string login_path, "/login"
string account_path, "/account"
string home_path, "/"

buffer state, STATE_LENGTH
buffer returned_state, STATE_LENGTH
buffer code, 1024

section .text

view login_start.handle
    sub rsp, STATE_SIZE
    call Discord.is_configured
    test eax, eax
    jz .unavailable
    mov rdi, rsp
    mov esi, STATE_SIZE
    call Random.fill
    lea rdi, [state]
    mov rsi, rsp
    mov edx, STATE_SIZE
    call Hex.encode
    mov rdi, res
    lea rsi, [state_cookie]
    lea rdx, [state]
    mov ecx, STATE_SECONDS
    call Response.set_cookie
    lea rdi, [state]
    call Discord.authorize_url
    mov rsi, rax
    jmp .redirect
.unavailable:
    lea rsi, [login_path]
.redirect:
    mov rdi, res
    call Response.redirect
    add rsp, STATE_SIZE
endview

method Login.is_expected
    push rbx
    sub rsp, 16
    mov rbx, rdi
    lea rsi, [state_cookie]
    mov rdx, rsp
    call Request.cookie
    test eax, eax
    jz .done
    xor eax, eax
    cmp qword [rsp + String.length], STATE_LENGTH
    jne .done
    mov rdi, rbx
    lea rsi, [state_parameter]
    lea rdx, [returned_state]
    call Request.parameter
    test eax, eax
    jz .done
    mov rdi, rsp
    lea rsi, [returned_state]
    call String.equals
.done:
    add rsp, 16
    pop rbx
    ret

view login_callback.handle
    call Discord.is_configured
    test eax, eax
    jz .failed
    mov rdi, req
    call Login.is_expected
    test eax, eax
    jz .failed
    mov rdi, res
    lea rsi, [state_cookie]
    call Response.clear_cookie
    mov rdi, req
    lea rsi, [code_parameter]
    lea rdx, [code]
    call Request.parameter
    test eax, eax
    jz .failed
    lea rdi, [code]
    call Discord.fetch_profile
    test eax, eax
    jz .failed
    lea rdi, [Discord.identifier]
    lea rsi, [Discord.username]
    lea rdx, [Discord.display_name]
    call User.login
    test rax, rax
    jz .failed
    mov rdi, res
    mov rsi, [rax + User.id]
    call Session.start
    test eax, eax
    jz .failed
    mov rdi, res
    lea rsi, [account_path]
    call Response.redirect
    jmp .done
.failed:
    lea rdi, [login_failed_page]
    mov rsi, req
    mov rdx, res
    call SitePage.handle
.done:
endview

view logout.handle
    call Discord.is_configured
    mov rdi, req
    mov rsi, res
    call Session.end
    mov rdi, res
    lea rsi, [home_path]
    call Response.redirect
endview

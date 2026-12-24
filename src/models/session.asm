%include "website.inc"

%define TOKEN_SIZE 32
%define TOKEN_LENGTH TOKEN_SIZE * 2
%define SESSION_SECONDS 2592000

implement Session
record current_session, Session

string cookie_name, "session"
buffer token, TOKEN_LENGTH
buffer token_hash, TOKEN_LENGTH

section .bss

loaded: resq 1
active_user: resq 1

section .text

method Session.hash_token
    sub rsp, 40
    mov rdx, rsp
    mov rsi, [rdi + String.length]
    mov rdi, [rdi + String.data]
    call Sha256.hash
    lea rdi, [token_hash]
    call Buffer.clear
    lea rdi, [token_hash]
    mov rsi, rsp
    mov edx, SHA256_SIZE
    call Hex.encode
    add rsp, 40
    ret

method Session.now
    xor edi, edi
    system time
    ret

method Session.purge
    sub rsp, 24
    call Session.now
    mov [rsp], rax
    literal rdi, "DELETE FROM `sessions` WHERE `expires_at`<=?"
    call Statement.prepare
    test rax, rax
    jz .done
    mov edi, TYPE_INTEGER
    mov rsi, rsp
    call Statement.bind
    call Statement.execute
    test eax, eax
    jz .done
    call Statement.close
.done:
    add rsp, 24
    ret

method Session.start
    push rbx
    push r12
    sub rsp, 40
    mov rbx, rdi
    mov r12, rsi
    call Session.purge
    mov rdi, rsp
    mov esi, TOKEN_SIZE
    call Random.fill
    lea rdi, [token]
    call Buffer.clear
    lea rdi, [token]
    mov rsi, rsp
    mov edx, TOKEN_SIZE
    call Hex.encode
    lea rdi, [token]
    call Session.hash_token
    assign current_session + Session.token_hash, token_hash
    mov [current_session + Session.user_id], r12
    call Session.now
    add rax, SESSION_SECONDS
    mov [current_session + Session.expires_at], rax
    mov qword [current_session + Session.id], 0
    lea rdi, [current_session]
    call Model.save
    test eax, eax
    jz .done
    mov rdi, rbx
    lea rsi, [cookie_name]
    lea rdx, [token]
    mov ecx, SESSION_SECONDS
    call Response.set_cookie
    mov eax, 1
.done:
    add rsp, 40
    pop r12
    pop rbx
    ret

method Session.load
    sub rsp, 24
    lea rsi, [cookie_name]
    mov rdx, rsp
    call Request.cookie
    test eax, eax
    jz .missing
    cmp qword [rsp + String.length], TOKEN_LENGTH
    jne .missing
    mov rdi, rsp
    call Session.hash_token
    lea rdi, [current_session]
    mov esi, Session.token_hash
    lea rdx, [token_hash]
    call Model.find_by
    cmp eax, 1
    jne .missing
    call Session.now
    cmp rax, [current_session + Session.expires_at]
    jge .expired
    lea rdi, [current_user]
    mov rsi, [current_session + Session.user_id]
    call Model.find
    cmp eax, 1
    jne .missing
    lea rax, [current_user]
    jmp .done
.expired:
    lea rdi, [current_session]
    call Model.delete
.missing:
    xor eax, eax
.done:
    add rsp, 24
    ret

method Session.user
    cmp qword [loaded], 0
    jne .done
    mov qword [loaded], 1
    call Session.load
    mov [active_user], rax
.done:
    mov rax, [active_user]
    ret

method Session.end
    push rbx
    mov rbx, rsi
    call Session.user
    test rax, rax
    jz .clear
    lea rdi, [current_session]
    call Model.delete
.clear:
    mov rdi, rbx
    lea rsi, [cookie_name]
    call Response.clear_cookie
    pop rbx
    ret

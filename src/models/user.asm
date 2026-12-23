%include "website.inc"

implement User
record current_user, User

string admin_identifier, "544531983628238851"

section .text

method User.is_admin
    add rdi, User.discord_id
    lea rsi, [admin_identifier]
    jmp String.equals

method User.login
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    lea rbx, [current_user]
    mov rdi, rbx
    mov esi, User.discord_id
    mov rdx, r12
    call Model.find_by
    test eax, eax
    js .failed
    assign rbx + User.discord_id, r12
    assign rbx + User.username, r13
    assign rbx + User.display_name, r14
    mov rdi, rbx
    call Model.save
    test eax, eax
    cmovnz rax, rbx
    jmp .done
.failed:
    xor eax, eax
.done:
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

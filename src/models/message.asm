%include "website.inc"

%define WAIT_SECONDS 60

implement Message
record current_message, Message
buffer lock_name, 48

section .text

method Message.reserve
    push rbx
    mov rbx, [rdi + User.id]
    lea rdi, [lock_name]
    call Buffer.clear
    lea rdi, [lock_name]
    literal rsi, "website-message-"
    call Buffer.append_string
    lea rdi, [lock_name]
    mov rsi, rbx
    call Buffer.append_number
    lea rdi, [lock_name]
    pop rbx
    jmp Database.lock

method Message.is_too_soon
    push rbx
    sub rsp, 16
    mov rbx, rsp
    mov rax, [rdi + User.id]
    mov [rbx], rax
    lea rdi, [current_message]
    mov esi, Message.user_id
    mov rdx, rbx
    call Model.find_by
    cmp eax, 1
    jne .no
    xor edi, edi
    system time
    sub rax, [current_message + Message.created_at]
    cmp rax, WAIT_SECONDS
    setl al
    movzx eax, al
    jmp .done
.no:
    xor eax, eax
.done:
    add rsp, 16
    pop rbx
    ret

method Message.send
    push rbx
    lea rbx, [current_message]
    mov qword [rbx + Message.id], 0
    mov rax, [rdi + User.id]
    mov [rbx + Message.user_id], rax
    assign rbx + Message.username, rdi + User.username
    assign rbx + Message.email, rsi
    assign rbx + Message.body, rdx
    xor edi, edi
    system time
    mov [rbx + Message.created_at], rax
    mov rdi, rbx
    call Model.save
    pop rbx
    ret

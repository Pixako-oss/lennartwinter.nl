%include "website.inc"

section .rodata

align 8, db 0
NavLink.table:
istruc ComponentTable
    at ComponentTable.render, dq NavLink.render
iend

section .text

method NavLink.contains
    push rbx
    mov rbx, rdi
    mov rdi, rsi
    mov rsi, rbx
    mov rdx, [rbx + String.length]
    cmp rdx, 1
    je .home
    push rdi
    call String.starts_with
    pop rdi
    test eax, eax
    jz .done
    mov rdx, [rbx + String.length]
    cmp rdx, [rdi + String.length]
    je .done
    xor eax, eax
    mov rcx, [rdi + String.data]
    cmp byte [rcx + rdx], "/"
    sete al
    jmp .done
.home:
    call String.equals
.done:
    pop rbx
    ret

view NavLink.render
    raw '<a href="'
    output [self + NavLink.path]
    raw '"'
    mov rdi, [self + NavLink.path]
    lea rsi, [req + Request.path]
    call NavLink.contains
    test eax, eax
    jz .label
    raw ' aria-current="true"'
.label:
    raw ">"
    translate [self + NavLink.label]
    close "a"
endview

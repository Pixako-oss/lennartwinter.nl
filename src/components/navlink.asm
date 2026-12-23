%include "website.inc"

section .rodata

align 8, db 0
NavLink.table:
istruc ComponentTable
    at ComponentTable.render, dq NavLink.render
iend

section .text

view NavLink.render
    raw '<a href="'
    output [self + NavLink.path]
    raw '"'
    lea rdi, [req + Request.path]
    mov rsi, [self + NavLink.path]
    call String.equals
    test eax, eax
    jz .label
    raw ' aria-current="page"'
.label:
    raw ">"
    output [self + NavLink.label]
    close "a"
endview

%include "website.inc"

section .rodata

align 8, db 0
TileMap.table:
istruc ComponentTable
    at ComponentTable.render, dq TileMap.render
iend

section .text

method TileMap.register
    push rbx
    push r12
    push r13
    mov r13, rsi
    mov rbx, [rdi + TileMap.routes]
    mov r12, [rdi + TileMap.count]
.next:
    mov rdi, r13
    mov rsi, rbx
    call Router.add
    add rbx, Route_size
    dec r12
    jnz .next
    pop r13
    pop r12
    pop rbx
    ret

view TileMap.render
    push r13
    push r14
    mov r13, [self + TileMap.routes]
    mov r14, [self + TileMap.count]
    open "div", 'class="sky" aria-hidden="true"'
.next:
    raw '<img alt="" src="'
    output [r13 + Route.path]
    raw '">'
    add r13, Route_size
    dec r14
    jnz .next
    close "div"
    pop r14
    pop r13
endview

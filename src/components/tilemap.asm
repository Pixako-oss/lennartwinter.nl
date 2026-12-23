%include "website.inc"

%define HORIZONTAL_CYCLE 360000
%define VERTICAL_CYCLE 260000
%define HASH_START 12523
%define HASH_FACTOR 0x100000001b3

%defstr asset_version ASSET_VERSION
%strcat version_suffix "?v=", asset_version, '">'

buffer position, 64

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

method TileMap.hash_path
    mov rcx, [rdi + String.length]
    mov rsi, [rdi + String.data]
    mov rax, HASH_START
    mov r8, HASH_FACTOR
.next:
    test rcx, rcx
    jz .done
    movzx edx, byte [rsi]
    xor rax, rdx
    imul rax, r8
    inc rsi
    dec rcx
    jmp .next
.done:
    ret

method TileMap.append_delay
    xor edx, edx
    div rcx
    push rax
    push rdx
    lea rdi, [position]
    literal rsi, "-"
    call Buffer.append_string
    lea rdi, [position]
    pop rsi
    call Buffer.append_number
    lea rdi, [position]
    literal rsi, "ms"
    call Buffer.append_string
    pop rax
    ret

method TileMap.choose_position
    call TileMap.hash_path
    mov ecx, HORIZONTAL_CYCLE
    call TileMap.append_delay
    push rax
    lea rdi, [position]
    literal rsi, ","
    call Buffer.append_string
    pop rax
    mov ecx, VERTICAL_CYCLE
    jmp TileMap.append_delay

view TileMap.render
    push r13
    push r14
    mov r13, [self + TileMap.routes]
    mov r14, [self + TileMap.count]
    lea rdi, [req + Request.path]
    call TileMap.choose_position
    raw '<div class="sky" aria-hidden="true" style="animation-delay:'
    lea rax, [position]
    output rax
    raw '">'
.next:
    raw '<img alt="" decoding="async" fetchpriority="low" src="'
    output [r13 + Route.path]
    raw version_suffix
    add r13, Route_size
    dec r14
    jnz .next
    close "div"
    pop r14
    pop r13
endview

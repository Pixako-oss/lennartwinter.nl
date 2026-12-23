%include "website.inc"

%define SYS.clock_gettime 228
%define TICKER_CYCLE 45000

struc Timespec
    .seconds resq 1
    .nanoseconds resq 1
endstruc

buffer moment, 24

section .text

method Ticker.choose_moment
    sub rsp, Timespec_size
    mov eax, SYS.clock_gettime
    xor edi, edi
    mov rsi, rsp
    syscall
    imul rax, [rsp + Timespec.seconds], 1000
    mov rcx, rax
    mov rax, [rsp + Timespec.nanoseconds]
    xor edx, edx
    mov r8d, 1000000
    div r8
    add rax, rcx
    xor edx, edx
    mov ecx, TICKER_CYCLE
    div rcx
    add rsp, Timespec_size
    lea rdi, [moment]
    mov rsi, rdx
    jmp Buffer.append_number

view Ticker.items
    open "p"
    element "span", "fuck intel drivers"
    element "span", "it was dns"
    element "span", "go rewritten in rust: 0% faster 100% rust"
    element "span", "Nvidias CEO should of used PGP"
    element "span", "my setup too niche to get ratted"
    close "p"
endview

view Ticker.render
    call Ticker.choose_moment
    raw '<div class="ticker" aria-hidden="true" style="animation-delay:-'
    lea rax, [moment]
    output rax
    raw 'ms">'
    mov rdx, res
    call Ticker.items
    mov rdx, res
    call Ticker.items
    close "div"
endview

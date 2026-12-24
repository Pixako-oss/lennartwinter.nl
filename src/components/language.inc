%macro translation 3
[section .rodata]
%%dutch: db %2
%%dutch_end: db 0
%%english: db %3
%%english_end: db 0
align 8, db 0
%1: dq %%dutch, %%dutch_end - %%dutch, %%english, %%english_end - %%english
__SECT__
%endmacro

%macro translate 1
    mov rsi, %1
    add rsi, [Language.offset]
    mov rdi, res
    call Response.write_escaped
%endmacro

%macro say 2
    translation %%words, %1, %2
    lea rsi, [%%words]
    translate rsi
%endmacro

%macro phrase 3-4
%if %0 == 4
    open %1, %4
%else
    open %1
%endif
    say %2, %3
    close %1
%endmacro

extern Language.offset
extern Language.code
extern Language.load
extern Language.render
extern language_submit

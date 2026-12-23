struc Audio
    .base resb Handler_size
    .type resq 1
    .content resb Buffer_size
endstruc

%macro audio 3
[section .rodata]
%%content: incbin %3
%%end:
[section .data]
align 8, db 0
%1: dq Audio.table, %2, %%content, %%end - %%content, %%end - %%content, 0
__SECT__
%endmacro

extern Audio.table

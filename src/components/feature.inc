struc Feature
    .base resb Component_size
    .name resq 1
    .summary resq 1
endstruc

%macro feature 3
string %%name, %2
string %%summary, %3
[section .data]
align 8, db 0
%1: dq Feature.table, %%name, %%summary
__SECT__
%endmacro

extern Feature.table

struc Project
    .base resb Component_size
    .name resq 1
    .summary resq 1
    .source resq 1
endstruc

%macro project 4
string %%name, %2
string %%summary, %3
string %%source, %4
[section .data]
align 8, db 0
%1: dq Project.table, %%name, %%summary, %%source
__SECT__
%endmacro

extern Project.table

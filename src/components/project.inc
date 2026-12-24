struc Project
    .base resb Component_size
    .name resq 1
    .created resq 1
    .summary resq 1
    .source resq 1
endstruc

%macro project 7
string %%name, %2
string %%created, %3
string %%source, %4
translation %%summary, %5, %6, %7
[section .data]
align 8, db 0
%1: dq Project.table, %%name, %%created, %%summary, %%source
__SECT__
%endmacro

extern Project.table

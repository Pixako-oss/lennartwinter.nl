struc Project
    .base resb Component_size
    .name resq 1
    .created resq 1
    .summary resq 1
    .source resq 1
endstruc

%macro project 5
string %%name, %2
string %%created, %3
string %%summary, %4
string %%source, %5
[section .data]
align 8, db 0
%1: dq Project.table, %%name, %%created, %%summary, %%source
__SECT__
%endmacro

extern Project.table

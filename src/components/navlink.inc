struc NavLink
    .base resb Component_size
    .path resq 1
    .label resq 1
endstruc

%macro navlink 5
string %%path, %2
translation %%label, %3, %4, %5
[section .data]
align 8, db 0
%1: dq NavLink.table, %%path, %%label
__SECT__
%endmacro

extern NavLink.table

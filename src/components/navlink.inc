struc NavLink
    .base resb Component_size
    .path resq 1
    .label resq 1
endstruc

%macro navlink 3
string %%path, %2
string %%label, %3
[section .data]
align 8, db 0
%1: dq NavLink.table, %%path, %%label
__SECT__
%endmacro

extern NavLink.table

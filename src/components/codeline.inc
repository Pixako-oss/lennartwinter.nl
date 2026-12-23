struc CodeLine
    .base resb Component_size
    .instruction resq 1
    .operands resq 1
endstruc

%macro codeline 3
string %%instruction, %2
string %%operands, " ", %3, 10
[section .data]
align 8, db 0
%1: dq CodeLine.table, %%instruction, %%operands
__SECT__
%endmacro

extern CodeLine.table

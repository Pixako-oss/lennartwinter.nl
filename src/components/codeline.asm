%include "website.inc"

section .rodata

align 8, db 0
CodeLine.table:
istruc ComponentTable
    at ComponentTable.render, dq CodeLine.render
iend

section .text

view CodeLine.render
    open "b"
    output [self + CodeLine.instruction]
    close "b"
    output [self + CodeLine.operands]
endview

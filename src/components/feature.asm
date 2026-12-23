%include "website.inc"

section .rodata

align 8, db 0
Feature.table:
istruc ComponentTable
    at ComponentTable.render, dq Feature.render
iend

section .text

view Feature.render
    open "div", 'class="feature"'
    open "dt"
    output [self + Feature.name]
    close "dt"
    open "dd"
    output [self + Feature.summary]
    close "dd"
    close "div"
endview

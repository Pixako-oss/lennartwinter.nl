%include "website.inc"

section .rodata

align 8, db 0
Project.table:
istruc ComponentTable
    at ComponentTable.render, dq Project.render
iend

section .text

view Project.render
    open "article", 'class="card"'
    open "h2"
    output [self + Project.name]
    close "h2"
    open "p"
    output [self + Project.summary]
    close "p"
    raw '<a class="button" href="'
    output [self + Project.source]
    raw '" aria-label="Source code of '
    output [self + Project.name]
    raw '">Source code</a>'
    close "article"
endview

%include "website.inc"

section .rodata

align 8, db 0
Project.table:
istruc ComponentTable
    at ComponentTable.render, dq Project.render
iend

section .text

view Project.render
    open "article", 'class="row"'
    open "h2"
    output [self + Project.name]
    close "h2"
    open "time"
    say "Gemaakt op ", "Created ", "Erstellt am "
    output [self + Project.created]
    close "time"
    open "p"
    translate [self + Project.summary]
    close "p"
    raw '<a class="button quiet" target="_blank" rel="noopener" href="'
    output [self + Project.source]
    raw '" aria-label="'
    say "Broncode van ", "Source code of ", "Quellcode von "
    output [self + Project.name]
    say " (opent in een nieuw tabblad)", " (opens in a new tab)", " (öffnet in einem neuen Tab)"
    raw '">'
    say "Broncode", "Source code", "Quellcode"
    close "a"
    close "article"
endview

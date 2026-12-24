%include "website.inc"

sitepage MissingPage
titled_page missing_page, MissingPage.table, Status.not_found, "Pagina niet gevonden", "Page not found"

section .text

view MissingPage.body
    open "section", 'class="missing"'
    mov rdx, res
    call Star.render
    phrase "h1", "Pagina niet gevonden", "Page not found"
    open "p"
    say "Er is niets te vinden op ", "There is nothing at "
    open "code"
    lea rax, [req + Request.path]
    output rax
    close "code"
    close "p"
    phrase "a", "Terug naar home", "Back to home", 'class="button" href="/"'
    close "section"
endview

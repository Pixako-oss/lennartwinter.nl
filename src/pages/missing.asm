%include "website.inc"

sitepage MissingPage
titled_page missing_page, MissingPage.table, Status.not_found, "Pagina niet gevonden", "Page not found", "Seite nicht gefunden"

section .text

view MissingPage.body
    open "section", 'class="missing"'
    mov rdx, res
    call Star.render
    phrase "h1", "Pagina niet gevonden", "Page not found", "Seite nicht gefunden"
    open "p"
    say "Er is niets te vinden op ", "There is nothing at ", "Hier gibt es nichts: "
    open "code"
    lea rax, [req + Request.path]
    output rax
    close "code"
    close "p"
    phrase "a", "Terug naar home", "Back to home", "Zurück zu Home", 'class="button" href="/"'
    close "section"
endview

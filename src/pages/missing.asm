%include "website.inc"

sitepage MissingPage
page missing_page, MissingPage.table, Status.not_found, "Page not found | Lennart Winter"

section .text

view MissingPage.body
    open "section", 'class="missing"'
    element "p", "404", 'class="code"'
    element "h1", "Page not found"
    open "p"
    text "There is nothing at "
    open "code"
    lea rax, [req + Request.path]
    output rax
    close "code"
    close "p"
    element "a", "Back to home", 'class="button" href="/"'
    close "section"
endview

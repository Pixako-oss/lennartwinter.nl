%include "website.inc"

sitepage MissingPage
page missing_page, MissingPage.table, Status.not_found, "Page not found | asmonly"

section .text

view MissingPage.body
    element "h1", "Page not found"
    open "p", 'class="lead"'
    text "There is nothing at "
    open "code"
    lea rax, [req + Request.path]
    output rax
    close "code"
    text "."
    close "p"
    element "a", "Go to the home page", 'href="/"'
endview

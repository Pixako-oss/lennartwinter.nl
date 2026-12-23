%include "website.inc"

sitepage ContactPage
page contact_page, ContactPage.table, Status.ok, "Contact | Lennart Winter"

section .text

view ContactPage.body
    open "section", 'class="panel"'
    element "h1", "Contact"
    element "p", "You can find me and the code of my projects on GitHub."
    element "a", "Go to my GitHub", 'class="button" href="https://github.com/Pixako-oss"'
    close "section"
endview

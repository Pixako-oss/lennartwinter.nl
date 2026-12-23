%include "website.inc"

sitepage HomePage
page home_page, HomePage.table, Status.ok, "asmonly"

feature router_feature, "Router", "Matches the request path to a handler object, with a fallback page for everything else."
feature page_feature, "Page", "A base class with virtual head, header, body and footer methods that each page can override."
feature component_feature, "Component", "Reusable pieces of markup, like the navigation links above and this row."
feature response_feature, "Response", "Collects the output, escapes text for HTML and sends it with the right headers."

section .rodata

align 8, db 0
sample: dq sample_text, sample_end - sample_text
sample_text:
    db "view HelloPage.body", 10
    db '    element "h1", "Hello"', 10
    db '    element "p", "Written in assembly."', 10
    db "endview", 10
sample_end:

section .text

view HomePage.body
    element "h1", "Websites written in x86 assembly"
    element "p", "asmonly is a small web framework for NASM. This page, its stylesheet and the server that sent it are all assembly.", 'class="lead"'
    open "pre"
    open "code"
    lea rax, [sample]
    output rax
    close "code"
    close "pre"
    element "h2", "What is in the library"
    open "dl"
    render router_feature
    render page_feature
    render component_feature
    render response_feature
    close "dl"
endview

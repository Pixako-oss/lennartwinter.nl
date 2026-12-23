%include "website.inc"

sitepage GreetPage
page greet_page, GreetPage.table, Status.ok, "Greet | asmonly"

string name_parameter, "name"
buffer visitor_name, REQUEST_CAPACITY

section .text

view GreetPage.body
    mov rdi, req
    lea rsi, [name_parameter]
    lea rdx, [visitor_name]
    call Request.parameter
    cmp qword [visitor_name + String.length], 0
    je .anonymous
    open "h1"
    text "Hello, "
    lea rax, [visitor_name]
    output rax
    text "!"
    close "h1"
    jmp .form
.anonymous:
    element "h1", "What is your name?"
.form:
    element "p", "The name is read from the query string, decoded and escaped before it is shown.", 'class="lead"'
    open "form", 'action="/greet"'
    element "label", "Name", 'for="name"'
    raw '<input id="name" name="name" maxlength="80" autocomplete="given-name" required>'
    element "button", "Greet me"
    close "form"
endview

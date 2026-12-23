%include "website.inc"

sitepage AccountPage, AccountPage.handle
page account_page, AccountPage.table, Status.ok, "Account | Lennart Winter"

string login_path, "/login"

section .text

view AccountPage.handle
    mov rdi, req
    call Session.user
    test rax, rax
    jz .anonymous
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call Page.handle
    jmp .done
.anonymous:
    mov rdi, res
    lea rsi, [login_path]
    call Response.redirect
.done:
endview

view AccountPage.body
    open "section", 'class="panel"'
    open "h1"
    text "Hi, "
    lea rax, [current_user + User.display_name]
    output rax
    close "h1"
    open "p"
    text "You are logged in with the Discord account "
    open "strong"
    lea rax, [current_user + User.username]
    output rax
    close "strong"
    text "."
    close "p"
    open "form", 'method="post" action="/logout"'
    element "button", "Log out", 'class="button"'
    close "form"
    close "section"
endview

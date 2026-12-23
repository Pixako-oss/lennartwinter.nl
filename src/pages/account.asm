%include "website.inc"

sitepage AccountPage, AccountPage.handle
page account_page, AccountPage.table, Status.ok, "Account | Lennart Winter"

string login_path, "/login"

%macro detail 2
    open "div"
    element "dt", %1
    open "dd"
    lea rax, [current_user + %2]
    output rax
    close "dd"
    close "div"
%endmacro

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
    open "section", 'class="page"'
    element "h1", "Your account"
    open "div", 'class="pane"'
    element "p", "These details come from your Discord account and are updated each time you log in."
    open "dl"
    detail "Name", User.display_name
    detail "Discord username", User.username
    detail "Discord ID", User.discord_id
    close "dl"
    open "form", 'method="post" action="/logout"'
    element "button", "Log out", 'class="button quiet"'
    close "form"
    close "div"
    close "section"
endview

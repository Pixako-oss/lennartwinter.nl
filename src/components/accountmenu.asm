%include "website.inc"

section .text

view AccountMenu.render_user
    open "button", 'class="account" popovertarget="account-menu"'
    open "span"
    lea rax, [self + User.display_name]
    output rax
    close "span"
    close "button"
    open "div", 'class="menu" id="account-menu" popover'
    open "p"
    text "Logged in as "
    open "strong"
    lea rax, [self + User.username]
    output rax
    close "strong"
    close "p"
    element "a", "Your account", 'href="/account"'
    mov rdi, self
    call User.is_admin
    test eax, eax
    jz .logout
    element "a", "Messages", 'href="/admin"'
.logout:
    open "form", 'method="post" action="/logout"'
    element "button", "Log out"
    close "form"
    close "div"
endview

view AccountMenu.render
    mov rdi, req
    call Session.user
    test rax, rax
    jz .anonymous
    mov rdi, rax
    mov rsi, req
    mov rdx, res
    call AccountMenu.render_user
    jmp .done
.anonymous:
    element "a", "Log in", 'class="account" href="/login"'
.done:
endview

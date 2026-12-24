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
    say "Ingelogd als ", "Logged in as ", "Angemeldet als "
    open "strong"
    lea rax, [self + User.username]
    output rax
    close "strong"
    close "p"
    phrase "a", "Je account", "Your account", "Dein Konto", 'href="/account"'
    mov rdi, self
    call User.is_admin
    test eax, eax
    jz .logout
    phrase "a", "Berichten", "Messages", "Nachrichten", 'href="/admin"'
.logout:
    open "form", 'method="post" action="/logout"'
    phrase "button", "Uitloggen", "Log out", "Abmelden"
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
    phrase "a", "Inloggen", "Log in", "Anmelden", 'class="account" href="/login"'
.done:
endview

%include "website.inc"

sitepage LoginPage, LoginPage.handle
page login_page, LoginPage.table, Status.ok, "Log in | Lennart Winter"

sitepage LoginFailedPage
page login_failed_page, LoginFailedPage.table, Status.bad_request, "Login failed | Lennart Winter"

string account_path, "/account"

section .text

view LoginPage.handle
    mov rdi, req
    call Session.user
    test rax, rax
    jnz .known
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call Page.handle
    jmp .done
.known:
    mov rdi, res
    lea rsi, [account_path]
    call Response.redirect
.done:
endview

view LoginPage.body
    open "section", 'class="gate"'
    element "h1", "Log in"
    call Discord.is_configured
    test eax, eax
    jz .unavailable
    element "p", "Log in with your Discord account. From Discord, this website only stores your ID and your names."
    element "a", "Log in with Discord", 'class="button wide" href="/auth/discord"'
    jmp .done
.unavailable:
    element "p", "Logging in is not set up yet."
.done:
    close "section"
endview

view LoginFailedPage.body
    open "section", 'class="gate"'
    element "h1", "Login failed"
    element "p", "Discord did not confirm the login, or it took too long. Please try again."
    element "a", "Try again", 'class="button wide" href="/login"'
    close "section"
endview

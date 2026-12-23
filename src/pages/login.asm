%include "website.inc"

sitepage LoginPage
page login_page, LoginPage.table, Status.ok, "Log in | Lennart Winter"

sitepage LoginFailedPage
page login_failed_page, LoginFailedPage.table, Status.bad_request, "Login failed | Lennart Winter"

section .text

view LoginPage.body
    open "section", 'class="panel"'
    element "h1", "Log in"
    call Discord.is_configured
    test eax, eax
    jz .unavailable
    element "p", "Log in with your Discord account. This website only stores your Discord ID and your names."
    element "a", "Log in with Discord", 'class="button" href="/auth/discord"'
    jmp .done
.unavailable:
    element "p", "Logging in is not set up yet."
.done:
    close "section"
endview

view LoginFailedPage.body
    open "section", 'class="panel"'
    element "h1", "Login failed"
    element "p", "Discord did not confirm the login, or it took too long. Please try again."
    element "a", "Try again", 'class="button" href="/login"'
    close "section"
endview

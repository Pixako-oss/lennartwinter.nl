%include "website.inc"

sitepage LoginPage, LoginPage.handle
titled_page login_page, LoginPage.table, Status.ok, "Inloggen", "Log in", "Anmelden"

sitepage LoginFailedPage
titled_page login_failed_page, LoginFailedPage.table, Status.bad_request, "Inloggen mislukt", "Login failed", "Anmeldung fehlgeschlagen"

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
    call SitePage.handle
    jmp .done
.known:
    mov rdi, res
    lea rsi, [account_path]
    call Response.redirect
.done:
endview

view LoginPage.body
    open "section", 'class="gate"'
    phrase "h1", "Inloggen", "Log in", "Anmelden"
    call Discord.is_configured
    test eax, eax
    jz .unavailable
    phrase "p", "Log in met je Discord-account. Van Discord slaat deze website alleen je ID en je namen op.", "Log in with your Discord account. From Discord, this website only stores your ID and your names.", "Melde dich mit deinem Discord-Konto an. Von Discord speichert diese Website nur deine ID und deine Namen."
    phrase "a", "Inloggen met Discord", "Log in with Discord", "Mit Discord anmelden", 'class="button wide" href="/auth/discord"'
    jmp .done
.unavailable:
    phrase "p", "Inloggen is nog niet ingesteld.", "Logging in is not set up yet.", "Die Anmeldung ist noch nicht eingerichtet."
.done:
    close "section"
endview

view LoginFailedPage.body
    open "section", 'class="gate"'
    phrase "h1", "Inloggen mislukt", "Login failed", "Anmeldung fehlgeschlagen"
    phrase "p", "Discord heeft het inloggen niet bevestigd, of het duurde te lang. Probeer het opnieuw.", "Discord did not confirm the login, or it took too long. Please try again.", "Discord hat die Anmeldung nicht bestätigt, oder es hat zu lange gedauert. Bitte versuche es noch einmal."
    phrase "a", "Opnieuw proberen", "Try again", "Erneut versuchen", 'class="button wide" href="/login"'
    close "section"
endview

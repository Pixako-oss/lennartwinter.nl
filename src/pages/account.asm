%include "website.inc"

sitepage AccountPage, AccountPage.handle
titled_page account_page, AccountPage.table, Status.ok, "Account", "Account", "Konto"

string login_path, "/login"

%macro detail 4
    open "div"
    phrase "dt", %1, %2, %3
    open "dd"
    lea rax, [current_user + %4]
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
    call SitePage.handle
    jmp .done
.anonymous:
    mov rdi, res
    lea rsi, [login_path]
    call Response.redirect
.done:
endview

view AccountPage.body
    open "section", 'class="page"'
    phrase "h1", "Je account", "Your account", "Dein Konto"
    open "div", 'class="pane"'
    phrase "p", "Deze gegevens komen van je Discord-account en worden bijgewerkt elke keer dat je inlogt.", "These details come from your Discord account and are updated each time you log in.", "Diese Angaben stammen aus deinem Discord-Konto und werden bei jeder Anmeldung aktualisiert."
    open "dl"
    detail "Naam", "Name", "Name", User.display_name
    detail "Discord-gebruikersnaam", "Discord username", "Discord-Benutzername", User.username
    detail "Discord-ID", "Discord ID", "Discord-ID", User.discord_id
    close "dl"
    open "form", 'method="post" action="/logout"'
    phrase "button", "Uitloggen", "Log out", "Abmelden", 'class="button quiet"'
    close "form"
    close "div"
    close "section"
endview

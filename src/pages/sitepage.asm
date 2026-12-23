%include "website.inc"

navlink home_link, "/", "Home"
navlink projects_link, "/projects", "Projects"
navlink blog_link, "/blog", "Blog"
navlink contact_link, "/contact", "Contact"
navlink login_link, "/login", "Log in"
navlink account_link, "/account", "Account"

section .text

view SitePage.head
    raw '<meta name="description" content="The portfolio of Lennart Winter.">'
    raw '<meta name="theme-color" content="#0b0a0e">'
    raw '<link rel="stylesheet" href="/style.css"><link rel="icon" href="data:,">'
endview

view SitePage.header
    mov rdi, res
    literal rsi, "Cache-Control"
    literal rdx, "private, no-cache"
    call Response.header
    render sky
    open "header"
    open "div", 'class="bar"'
    open "a", 'class="brand" href="/"'
    text "Lennart"
    element "span", "Winter"
    close "a"
    open "nav", 'aria-label="Main"'
    render home_link
    render projects_link
    render blog_link
    render contact_link
    mov rdi, req
    call Session.user
    test rax, rax
    jz .anonymous
    render account_link
    jmp .end
.anonymous:
    render login_link
.end:
    close "nav"
    close "div"
    close "header"
    open "main"
endview

view SitePage.footer
    close "main"
    open "footer"
    element "p", "© 2026 Lennart Winter"
    open "p", 'class="note"'
    text "Background: "
    element "a", "The Triangulum Galaxy", 'href="https://esahubble.org/images/heic1901a/"'
    text ", NASA, ESA, and M. Durbin, J. Dalcanton, and B. F. Williams (University of Washington), "
    element "a", "CC BY 4.0", 'href="https://creativecommons.org/licenses/by/4.0/"'
    close "p"
    close "footer"
endview

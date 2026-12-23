%include "website.inc"

navlink home_link, "/", "Home"
navlink about_link, "/about", "About"
navlink greet_link, "/greet", "Greet"

section .text

view SitePage.head
    raw '<link rel="stylesheet" href="/style.css"><link rel="icon" href="data:,">'
endview

view SitePage.header
    open "header"
    element "a", "asmonly", 'class="brand" href="/"'
    open "nav", 'aria-label="Main"'
    render home_link
    render about_link
    render greet_link
    close "nav"
    close "header"
    open "main"
endview

view SitePage.footer
    close "main"
    element "footer", "Served by x86-64 assembly, with no libc and no runtime."
endview

%include "website.inc"

sitepage HomePage
page home_page, HomePage.table, Status.ok, "Lennart Winter"

codeline home_line, "route", 'site_router, "/", home_page'
codeline style_line, "route", 'site_router, "/style.css", stylesheet'
codeline server_line, "lea", "rdi, [site_server]"
codeline run_line, "call", "Server.run"

section .text

view HomePage.body
    open "section", 'class="hero"'
    open "div"
    element "h1", "Lennart Winter"
    element "p", "Welcome to my portfolio", 'class="subtitle"'
    element "p", "This is where I show the things I make. Even this page is one of them: it is served by a web framework written in x86 assembly."
    element "a", "See my projects", 'class="button" href="/projects"'
    close "div"
    open "figure"
    open "pre", 'tabindex="0" aria-label="Assembly code"'
    open "code"
    render home_line
    render style_line
    render server_line
    render run_line
    close "code"
    close "pre"
    element "figcaption", "Part of the code that starts this website"
    close "figure"
    close "section"
endview

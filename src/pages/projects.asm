%include "website.inc"

sitepage ProjectsPage
page projects_page, ProjectsPage.table, Status.ok, "Projects | Lennart Winter"

project asmonly_project, "asmonly", "A web framework written in x86 assembly. It has its own HTTP server, router, pages and components, and does not use a C library.", "https://github.com/Pixako-oss/asmonly"
project website_project, "lennartwinter.nl", "The website you are looking at. It is built with asmonly, so the pages and the styling are written in assembly too.", "https://github.com/Pixako-oss/lennartwinter.nl"

section .text

view ProjectsPage.body
    open "section", 'class="panel"'
    element "h1", "Projects"
    open "div", 'class="cards"'
    render asmonly_project
    render website_project
    close "div"
    close "section"
endview

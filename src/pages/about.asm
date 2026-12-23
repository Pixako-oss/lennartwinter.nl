%include "website.inc"

sitepage AboutPage
page about_page, AboutPage.table, Status.ok, "About | asmonly"

section .text

view AboutPage.body
    element "h1", "About this site"
    element "p", "The website links against the asmonly library and talks to the Linux kernel directly through system calls.", 'class="lead"'
    element "h2", "How a request is answered"
    open "ol"
    element "li", "The server accepts the connection and forks a process to handle it."
    element "li", "Request reads the headers and splits out the method, path and query."
    element "li", "Router finds the handler for the path and calls its handle method through a vtable."
    element "li", "Page writes the document and calls the methods that the page overrides."
    element "li", "Response sends the headers and the body, then the process exits."
    close "ol"
endview

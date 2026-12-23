%include "website.inc"

sitepage HomePage
page home_page, HomePage.table, Status.ok, "Lennart Winter"

codeline home_line, "route", 'site_router, "/", home_page'
codeline style_line, "route", 'site_router, "/style.css", stylesheet'
codeline server_line, "lea", "rdi, [site_server]"
codeline run_line, "call", "Server.run"

section .text

view HomePage.about
    open "section", 'class="about"'
    open "div"
    element "h2", "Work-qualified"
    open "ul"
    element "li", "Laravel and PHP"
    element "li", "MySQL"
    element "li", "Python 3.4"
    element "li", "C#, WinUI 3 and UWP"
    element "li", "Visual Basic"
    open "li"
    text "Sockets in most programming languages: Python, C, "
    element "span", "C++", 'class="whole"'
    text ", C#, you name it"
    close "li"
    element "li", "Docker and containerization"
    element "li", "Diagrams"
    close "ul"
    close "div"
    open "div"
    element "h2", "Can (probably) do"
    open "ul"
    element "li", "Node.js"
    element "li", "C++"
    element "li", "Front-end stuff (HTML, CSS and JS)"
    open "li"
    text "Sit and listen in corporate meetings, "
    element "s", "argue with managers"
    text " create mutual understanding between departments"
    close "li"
    close "ul"
    close "div"
    close "section"
endview

view HomePage.code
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
endview

view HomePage.introduction
    open "section", 'class="centered"'
    element "h2", "Who am I?"
    element "p", "A 21-year-old software developer from the Netherlands with a fixation on DevOps and all things Linux."
    open "div", 'class="actions"'
    element "a", "See my projects", 'class="button" href="/projects"'
    element "a", "Read the blog", 'class="button quiet" href="/blog"'
    close "div"
    close "section"
endview

view HomePage.body
    open "section", 'class="hero"'
    open "button", 'class="launch" type="button" aria-label="Star"'
    mov rdx, res
    call Star.render
    close "button"
    open "div"
    open "h1"
    text "Lennart "
    element "span", "Winter"
    close "h1"
    element "p", "Welcome to my website", 'class="subtitle"'
    close "div"
    close "section"
    open "div", 'class="divider"'
    close "div"
    open "div", 'class="sheet"'
    mov rdx, res
    call HomePage.introduction
    mov rdx, res
    call HomePage.about
    mov rdx, res
    call HomePage.code
    element "p", "I'm an engineer by nature. If you see smelly code, it means you haven't paid me enough to buy proper cooking instruments.", 'class="centered"'
    close "div"
endview

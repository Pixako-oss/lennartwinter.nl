%include "website.inc"

sitepage HomePage
translation home_title, "Lennart Winter", "Lennart Winter", "Lennart Winter"

section .data

align 8, db 0
home_page: dq HomePage.table, Status.ok, home_title

codeline home_line, "route", 'site_router, "/", home_page'
codeline style_line, "route", 'site_router, "/style.css", stylesheet'
codeline server_line, "lea", "rdi, [site_server]"
codeline run_line, "call", "Server.run"

section .text

view HomePage.about
    open "section", 'class="about"'
    open "div"
    phrase "h2", "Vakbekwaam in", "Work-qualified", "Fachkundig in"
    open "ul"
    phrase "li", "Laravel en PHP", "Laravel and PHP", "Laravel und PHP"
    element "li", "MySQL"
    element "li", "Python 3.4"
    phrase "li", "C#, WinUI 3 en UWP", "C#, WinUI 3 and UWP", "C#, WinUI 3 und UWP"
    element "li", "Visual Basic"
    open "li"
    say "Sockets in de meeste programmeertalen: Python, C, ", "Sockets in most programming languages: Python, C, ", "Sockets in den meisten Programmiersprachen: Python, C, "
    element "span", "C++", 'class="whole"'
    say ", C#, noem maar op", ", C#, you name it", ", C#, was auch immer"
    close "li"
    phrase "li", "Docker en containerisatie", "Docker and containerization", "Docker und Containerisierung"
    phrase "li", "Diagrammen", "Diagrams", "Diagramme"
    close "ul"
    close "div"
    open "div"
    phrase "h2", "Kan ik (waarschijnlijk) ook", "Can (probably) do", "Kann ich (wahrscheinlich) auch"
    open "ul"
    element "li", "Node.js"
    element "li", "C++"
    phrase "li", "Front-end-dingen (HTML, CSS en JS)", "Front-end stuff (HTML, CSS and JS)", "Frontend-Kram (HTML, CSS und JS)"
    open "li"
    say "Stilzitten en luisteren in zakelijke vergaderingen, ", "Sit and listen in corporate meetings, ", "In Firmenmeetings sitzen und zuhören, "
    phrase "s", "ruziën met managers", "argue with managers", "mit Managern streiten"
    say " wederzijds begrip creëren tussen afdelingen", " create mutual understanding between departments", " gegenseitiges Verständnis zwischen Abteilungen schaffen"
    close "li"
    close "ul"
    close "div"
    close "section"
endview

view HomePage.code
    open "figure"
    raw '<pre tabindex="0" aria-label="'
    say "Assemblycode", "Assembly code", "Assemblercode"
    raw '">'
    open "code"
    render home_line
    render style_line
    render server_line
    render run_line
    close "code"
    close "pre"
    phrase "figcaption", "Een deel van de code die deze website start", "Part of the code that starts this website", "Ein Teil des Codes, der diese Website startet"
    close "figure"
endview

view HomePage.introduction
    open "section", 'class="centered"'
    phrase "h2", "Wie ben ik?", "Who am I?", "Wer bin ich?"
    phrase "p", "Een 21-jarige softwareontwikkelaar uit Nederland met een fixatie op DevOps en alles wat met Linux te maken heeft.", "A 21-year-old software developer from the Netherlands with a fixation on DevOps and all things Linux.", "Ein 21-jähriger Softwareentwickler aus den Niederlanden mit einer Fixierung auf DevOps und alles rund um Linux."
    open "div", 'class="actions"'
    phrase "a", "Bekijk mijn projecten", "See my projects", "Meine Projekte ansehen", 'class="button" href="/projects"'
    phrase "a", "Lees de blog", "Read the blog", "Blog lesen", 'class="button quiet" href="/blog"'
    close "div"
    close "section"
endview

view HomePage.body
    open "section", 'class="hero"'
    raw '<button class="launch" type="button" aria-label="'
    say "Ster", "Star", "Stern"
    raw '">'
    mov rdx, res
    call Star.render
    close "button"
    open "div"
    open "h1"
    text "Lennart "
    element "span", "Winter"
    close "h1"
    phrase "p", "Welkom op mijn website", "Welcome to my website", "Willkommen auf meiner Website", 'class="subtitle"'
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
    phrase "p", "Ik ben een engineer in hart en nieren. Als je code ziet die stinkt, heb je me niet genoeg betaald om fatsoenlijk kookgerei te kopen.", "I'm an engineer by nature. If you see smelly code, it means you haven't paid me enough to buy proper cooking instruments.", "Ich bin Engineer aus Leidenschaft. Wenn du Code siehst, der stinkt, hast du mir nicht genug bezahlt, um vernünftiges Kochgeschirr zu kaufen.", 'class="centered"'
    close "div"
endview

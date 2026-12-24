%include "website.inc"

%defstr asset_version ASSET_VERSION

navlink home_link, "/", "Home", "Home", "Home"
navlink projects_link, "/projects", "Projecten", "Projects", "Projekte"
navlink blog_link, "/blog", "Blog", "Blog", "Blog"
navlink contact_link, "/contact", "Contact", "Contact", "Kontakt"

section .text

%macro part 1
    mov rdi, self
    mov rsi, req
    mov rdx, res
    invoke %1
%endmacro

view SitePage.handle
    mov rdi, req
    call Language.load
    mov rax, [self + Page.status]
    mov [res + Response.status], rax
    lea rax, [ContentType.html]
    mov [res + Response.type], rax
    raw '<!doctype html><html lang="'
    lea rax, [Language.code]
    translate rax
    raw '"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">'
    open "title"
    translate [self + Page.title]
    close "title"
    part PageTable.head
    raw "</head><body>"
    part PageTable.header
    part PageTable.body
    part PageTable.footer
    raw "</body></html>"
endview

view SitePage.links
    render home_link
    render projects_link
    render blog_link
    render contact_link
endview

view SitePage.head
    raw '<meta name="description" content="'
    say "De website van Lennart Winter", "The website of Lennart Winter", "Die Website von Lennart Winter"
    raw '">'
    raw '<meta property="og:site_name" content="Lennart Winter"><meta property="og:type" content="website">'
    raw '<meta property="og:description" content="'
    say "De website van Lennart Winter", "The website of Lennart Winter", "Die Website von Lennart Winter"
    raw '"><meta property="og:title" content="'
    translate [self + Page.title]
    raw '"><meta name="theme-color" content="#000000">'
    raw '<link rel="icon" href="/favicon.ico?v=', asset_version, '" sizes="16x16 32x32 48x48"><link rel="icon" href="/favicon.png?v=', asset_version, '" type="image/png" sizes="192x192">'
    raw '<link rel="apple-touch-icon" href="/apple-touch-icon.png?v=', asset_version, '">'
    raw '<link rel="preload" href="/fonts/vt323.woff2?v=', asset_version, '" as="font" type="font/woff2" crossorigin>'
    raw '<link rel="preload" href="/fonts/tiny5.woff2?v=', asset_version, '" as="font" type="font/woff2" crossorigin>'
    raw '<script src="/navigation.js?v=', asset_version, '" defer></script>'
    mov rdx, res
    call Stylesheet.link
endview

view SitePage.header
    mov rdi, res
    literal rsi, "Cache-Control"
    literal rdx, "private, no-cache"
    call Response.header
    mov rdi, res
    literal rsi, "Content-Security-Policy"
    literal rdx, "default-src 'none'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self'; connect-src 'self'; form-action 'self'; base-uri 'none'; frame-ancestors 'none'"
    call Response.header
    mov rdx, res
    call Loader.render
    phrase "a", "Naar de inhoud", "Skip to content", "Zum Inhalt", 'class="skip" href="#content"'
    render sky
    open "header"
    mov rdx, res
    call Ticker.render
    open "div", 'class="bar"'
    open "a", 'class="brand" href="/"'
    text "Lennart"
    element "span", "Winter"
    close "a"
    raw '<nav aria-label="'
    say "Hoofdmenu", "Main", "Hauptmenü"
    raw '">'
    mov rsi, req
    mov rdx, res
    call SitePage.links
    close "nav"
    mov rsi, req
    mov rdx, res
    call Language.render
    mov rdx, res
    call Sound.render
    mov rsi, req
    mov rdx, res
    call AccountMenu.render
    close "div"
    close "header"
    open "main", 'id="content"'
endview

view SitePage.footer
    close "main"
    open "footer"
    open "div", 'class="bar"'
    raw '<nav aria-label="'
    say "Voettekst", "Footer", "Fußzeile"
    raw '">'
    mov rsi, req
    mov rdx, res
    call SitePage.links
    element "a", "GitHub", 'href="https://github.com/Pixako-oss"'
    close "nav"
    element "p", "© 2026 Lennart Winter"
    open "p", 'class="note"'
    say "Achtergrond: ", "Background: ", "Hintergrund: "
    element "a", "The Triangulum Galaxy", 'href="https://esahubble.org/images/heic1901a/"'
    text ", NASA, ESA, and M. Durbin, J. Dalcanton, and B. F. Williams (University of Washington), "
    element "a", "CC BY 4.0", 'href="https://creativecommons.org/licenses/by/4.0/"'
    close "p"
    open "p", 'class="note"'
    say "Pictogram: bewerkt van ", "Icon: edited from ", "Symbol: bearbeitet nach "
    element "a", "The sky around the star HD 10180", 'href="https://www.eso.org/public/images/eso1035b/"'
    say ", ESO, Digitized Sky Survey 2. Met dank aan: Davide De Martin, ", ", ESO, Digitized Sky Survey 2. Acknowledgement: Davide De Martin, ", ", ESO, Digitized Sky Survey 2. Mit Dank an: Davide De Martin, "
    element "a", "CC BY 4.0", 'href="https://creativecommons.org/licenses/by/4.0/"'
    close "p"
    close "div"
    close "footer"
endview

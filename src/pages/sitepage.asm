%include "website.inc"

%defstr asset_version ASSET_VERSION

navlink home_link, "/", "Home"
navlink projects_link, "/projects", "Projects"
navlink blog_link, "/blog", "Blog"
navlink contact_link, "/contact", "Contact"

section .text

view SitePage.links
    render home_link
    render projects_link
    render blog_link
    render contact_link
endview

view SitePage.head
    raw '<meta name="description" content="The portfolio of Lennart Winter.">'
    raw '<meta property="og:site_name" content="Lennart Winter"><meta property="og:type" content="website">'
    raw '<meta property="og:description" content="The portfolio of Lennart Winter."><meta property="og:title" content="'
    output [self + Page.title]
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
    mov rdx, res
    call Loader.render
    element "a", "Skip to content", 'class="skip" href="#content"'
    render sky
    open "header"
    mov rdx, res
    call Ticker.render
    open "div", 'class="bar"'
    open "a", 'class="brand" href="/"'
    text "Lennart"
    element "span", "Winter"
    close "a"
    open "nav", 'aria-label="Main"'
    mov rsi, req
    mov rdx, res
    call SitePage.links
    close "nav"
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
    open "nav", 'aria-label="Footer"'
    mov rsi, req
    mov rdx, res
    call SitePage.links
    element "a", "GitHub", 'href="https://github.com/Pixako-oss"'
    close "nav"
    element "p", "© 2026 Lennart Winter"
    open "p", 'class="note"'
    text "Background: "
    element "a", "The Triangulum Galaxy", 'href="https://esahubble.org/images/heic1901a/"'
    text ", NASA, ESA, and M. Durbin, J. Dalcanton, and B. F. Williams (University of Washington), "
    element "a", "CC BY 4.0", 'href="https://creativecommons.org/licenses/by/4.0/"'
    close "p"
    open "p", 'class="note"'
    text "Icon: edited from "
    element "a", "The sky around the star HD 10180", 'href="https://www.eso.org/public/images/eso1035b/"'
    text ", ESO, Digitized Sky Survey 2. Acknowledgement: Davide De Martin, "
    element "a", "CC BY 4.0", 'href="https://creativecommons.org/licenses/by/4.0/"'
    close "p"
    close "div"
    close "footer"
endview

%include "website.inc"

sitepage Post

section .text

view Post.body
    open "article", 'class="page"'
    open "h1"
    translate [self + Post.heading]
    close "h1"
    open "time"
    output [self + Post.date]
    close "time"
    open "div", 'class="pane"'
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call [self + Post.content]
    phrase "a", "Terug naar alle berichten", "Back to all posts", "Zurück zu allen Beiträgen", 'class="button quiet" href="/blog"'
    close "div"
    close "article"
endview

view Post.preview
    open "article", 'class="row link"'
    open "h2"
    raw '<a href="'
    output [self + Post.route + Route.path]
    raw '">'
    translate [self + Post.heading]
    close "a"
    close "h2"
    open "time"
    output [self + Post.date]
    close "time"
    open "p"
    translate [self + Post.summary]
    close "p"
    close "article"
endview

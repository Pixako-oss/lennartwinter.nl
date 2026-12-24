%include "website.inc"

sitepage BlogPage
titled_page blog_page, BlogPage.table, Status.ok, "Blog", "Blog", "Blog"

%macro publish 1
extern %1
    dq %1
%endmacro

section .data

align 8, db 0
posts:
publish test_post
posts_end:

section .text

method Blog.register
    push rbx
    push r12
    mov r12, rdi
    lea rbx, [posts]
.next:
    mov rdi, r12
    mov rsi, [rbx]
    add rsi, Post.route
    call Router.add
    add rbx, 8
    lea rax, [posts_end]
    cmp rbx, rax
    jb .next
    pop r12
    pop rbx
    ret

view BlogPage.body
    push r13
    open "section", 'class="page"'
    element "h1", "Blog"
    lea r13, [posts]
.next:
    mov rdi, [r13]
    mov rsi, req
    mov rdx, res
    call Post.preview
    add r13, 8
    lea rax, [posts_end]
    cmp r13, rax
    jb .next
    close "section"
    pop r13
endview

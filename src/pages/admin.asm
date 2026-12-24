%include "website.inc"

%define PAGE_LIMIT 10
%define NEWEST 0x7fffffffffffffff

sitepage AdminPage, AdminPage.handle
titled_page admin_page, AdminPage.table, Status.ok, "Berichten", "Messages", "Nachrichten"

string login_path, "/login"
string before_name, "before"

buffer before, 24
buffer date, 32
buffer oldest, 24

section .text

view AdminPage.handle
    mov rdi, req
    call Session.user
    test rax, rax
    jz .anonymous
    mov rdi, rax
    call User.is_admin
    mov rdi, self
    lea rcx, [missing_page]
    test eax, eax
    cmovz rdi, rcx
    mov rsi, req
    mov rdx, res
    call SitePage.handle
    jmp .done
.anonymous:
    mov rdi, res
    lea rsi, [login_path]
    call Response.redirect
.done:
endview

view AdminPage.render_message
    open "article", 'class="row message"'
    open "h2"
    lea rax, [self + Message.username]
    output rax
    close "h2"
    lea rdi, [date]
    call Buffer.clear
    lea rdi, [date]
    mov rsi, [self + Message.created_at]
    call Date.append
    open "time"
    lea rax, [date]
    output rax
    close "time"
    open "p"
    lea rax, [self + Message.body]
    output rax
    close "p"
    raw '<a href="mailto:'
    lea rax, [self + Message.email]
    output rax
    raw '">'
    lea rax, [self + Message.email]
    output rax
    close "a"
    close "article"
endview

method AdminPage.first_identifier
    mov rdi, rsi
    lea rsi, [before_name]
    lea rdx, [before]
    call Request.parameter
    lea rdi, [before]
    call String.parse_number
    mov rcx, NEWEST
    test rax, rax
    cmovz rax, rcx
    ret

view AdminPage.render_messages
    push r13
    xor r13d, r13d
    call AdminPage.first_identifier
    lea rdi, [current_message]
    mov rsi, rax
    mov edx, PAGE_LIMIT
    call Model.list
    test eax, eax
    jz .failed
.next:
    lea rdi, [current_message]
    call Model.next
    test eax, eax
    js .failed
    jz .finish
    inc r13d
    lea rdi, [current_message]
    mov rsi, req
    mov rdx, res
    call AdminPage.render_message
    jmp .next
.failed:
    phrase "p", "De berichten konden niet worden geladen.", "The messages could not be loaded.", "Die Nachrichten konnten nicht geladen werden.", 'class="notice problem" role="alert"'
    jmp .done
.finish:
    test r13d, r13d
    jnz .more
    phrase "p", "Er zijn hier geen berichten.", "There are no messages here.", "Hier gibt es keine Nachrichten.", 'class="pane"'
.more:
    cmp r13d, PAGE_LIMIT
    jb .done
    lea rdi, [oldest]
    mov rsi, [current_message + Message.id]
    call Buffer.append_number
    raw '<a class="button quiet" href="/admin?before='
    lea rax, [oldest]
    output rax
    raw '">'
    say "Oudere berichten", "Older messages", "Ältere Nachrichten"
    close "a"
.done:
    pop r13
endview

view AdminPage.body
    open "section", 'class="page"'
    phrase "h1", "Berichten", "Messages", "Nachrichten"
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call AdminPage.render_messages
    cmp qword [before + String.length], 0
    je .done
    phrase "a", "Nieuwste berichten", "Newest messages", "Neueste Nachrichten", 'class="button quiet" href="/admin"'
.done:
    close "section"
endview

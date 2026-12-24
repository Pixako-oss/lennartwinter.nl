%include "website.inc"

%define LANGUAGE_COUNT 3
%define LANGUAGE_SECONDS 31536000

action language_submit

translation Language.code, "nl", "en", "de"
string cookie_name, "language"
string page_name, "page"
string home_path, "/"

buffer choice, 8
buffer target, 2048

section .data

align 8, db 0
Language.offset: dq 0

section .text

method Language.find
    push rbx
    push r12
    mov r12, rdi
    lea rbx, [Language.code]
.next:
    mov rdi, r12
    mov rsi, rbx
    call String.equals
    test eax, eax
    mov rax, rbx
    jnz .done
    add rbx, String_size
    lea rcx, [Language.code + LANGUAGE_COUNT * String_size]
    cmp rbx, rcx
    jb .next
    xor eax, eax
.done:
    pop r12
    pop rbx
    ret

method Language.load
    sub rsp, 24
    lea rsi, [cookie_name]
    mov rdx, rsp
    call Request.cookie
    test eax, eax
    jz .done
    mov rdi, rsp
    call Language.find
    test rax, rax
    jz .done
    lea rcx, [Language.code]
    sub rax, rcx
    mov [Language.offset], rax
.done:
    add rsp, 24
    ret

method Language.target
    lea rax, [home_path]
    cmp qword [target + Buffer.overflow], 0
    jne .done
    mov rcx, [target + String.length]
    test rcx, rcx
    jz .done
    mov rdx, [target + String.data]
    cmp byte [rdx], "/"
    jne .done
    cmp rcx, 1
    je .done
    cmp byte [rdx + 1], "/"
    je .done
    cmp byte [rdx + 1], "\"
    je .done
    lea rax, [target]
.done:
    ret

view language_submit.handle
    mov rdi, req
    lea rsi, [cookie_name]
    lea rdx, [choice]
    call Request.form
    mov rdi, req
    lea rsi, [page_name]
    lea rdx, [target]
    call Request.form
    lea rdi, [choice]
    call Language.find
    test rax, rax
    jz .redirect
    mov rdi, res
    lea rsi, [cookie_name]
    mov rdx, rax
    mov ecx, LANGUAGE_SECONDS
    call Response.set_cookie
.redirect:
    call Language.target
    mov rdi, res
    mov rsi, rax
    call Response.redirect
endview

view Language.render_state
    raw ' aria-pressed="'
    literal rsi, "true"
    literal rax, "false"
    cmp self, [Language.offset]
    cmovne rsi, rax
    mov rdi, res
    call Response.write
    raw '">'
endview

view Language.render
    raw '<form class="language" method="post" action="/language" role="group" aria-label="'
    say "Taal", "Language", "Sprache"
    raw '"><input type="hidden" name="page" value="'
    lea rax, [req + Request.path]
    output rax
    cmp qword [req + Request.query + String.length], 0
    je .buttons
    raw "?"
    lea rax, [req + Request.query]
    output rax
.buttons:
    raw '"><button name="language" value="nl" lang="nl" title="Nederlands" aria-label="Nederlands"'
    xor edi, edi
    mov rdx, res
    call Language.render_state
    raw '<svg viewBox="0 0 24 16" shape-rendering="crispEdges" aria-hidden="true"><path fill="#fff" d="M0 0h24v16H0z"/><path fill="#c8102e" d="M0 0h24v5H0z"/><path fill="#1e4fa3" d="M0 11h24v5H0z"/></svg></button>'
    raw '<button name="language" value="en" lang="en" title="English" aria-label="English"'
    mov edi, String_size
    mov rdx, res
    call Language.render_state
    raw '<svg viewBox="0 0 24 16" aria-hidden="true"><path fill="#1e3f8f" d="M0 0h24v16H0z"/><path stroke="#fff" stroke-width="3.500" d="M0 0l24 16M24 0L0 16"/><path stroke="#c8102e" stroke-width="1.250" d="M0 0l24 16M24 0L0 16"/>'
    raw '<path fill="#fff" shape-rendering="crispEdges" d="M9 0h6v16H9zM0 5h24v6H0z"/><path fill="#c8102e" shape-rendering="crispEdges" d="M10.500 0h3v16h-3zM0 6.500h24v3H0z"/></svg></button>'
    raw '<button name="language" value="de" lang="de" title="Deutsch" aria-label="Deutsch"'
    mov edi, String_size * 2
    mov rdx, res
    call Language.render_state
    raw '<svg viewBox="0 0 24 16" shape-rendering="crispEdges" aria-hidden="true"><path fill="#1a1a1a" d="M0 0h24v6H0z"/><path fill="#dd0000" d="M0 5h24v6H0z"/><path fill="#ffce00" d="M0 11h24v5H0z"/></svg></button></form>'
endview

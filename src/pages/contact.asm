%include "website.inc"

%define MESSAGE_LIMIT 2000

sitepage ContactPage
page contact_page, ContactPage.table, Status.ok, "Contact | Lennart Winter"
page contact_problem_page, ContactPage.table, Status.bad_request, "Contact | Lennart Winter"
action contact_submit

string email_name, "email"
string message_name, "message"
string sent_name, "sent"
string login_path, "/login"
string sent_path, "/contact?sent=1"
string email_problem, "Please enter a valid email address, so I can reply to you."
string empty_problem, "Please write a message."
string long_problem, "Your message is too long. The limit is 2000 characters."
string soon_problem, "You just sent a message. Please wait a minute before sending another one."
string save_problem, "Your message could not be saved. Please try again later."

buffer email, 256
buffer message, 16384
buffer sent, 8

section .bss

problem: resq 1

section .text

method ContactPage.count_characters
    mov rcx, [rdi + String.length]
    mov rdi, [rdi + String.data]
    xor eax, eax
    xor edx, edx
.next:
    test rcx, rcx
    jz .done
    mov r8b, [rdi + rcx - 1]
    dec rcx
    cmp r8b, 13
    je .next
    mov r9b, r8b
    and r9b, 0xc0
    cmp r9b, 0x80
    je .next
    inc eax
    cmp r8b, " "
    jbe .next
    mov edx, 1
    jmp .next
.done:
    ret

method ContactPage.validate
    push rbx
    mov rbx, rdi
    lea rdi, [email]
    call Email.is_valid
    test eax, eax
    lea rax, [email_problem]
    jz .done
    lea rax, [long_problem]
    cmp qword [message + Buffer.overflow], 0
    jne .done
    lea rdi, [message]
    call ContactPage.count_characters
    mov ecx, eax
    lea rax, [empty_problem]
    test edx, edx
    jz .done
    lea rax, [long_problem]
    cmp ecx, MESSAGE_LIMIT
    ja .done
    mov rdi, rbx
    call Message.is_too_soon
    test eax, eax
    lea rax, [soon_problem]
    jnz .done
    mov rdi, rbx
    lea rsi, [email]
    lea rdx, [message]
    call Message.send
    test eax, eax
    lea rax, [save_problem]
    jz .done
    xor eax, eax
.done:
    pop rbx
    ret

view contact_submit.handle
    mov rdi, req
    call Session.user
    lea rsi, [login_path]
    test rax, rax
    jz .redirect
    push rax
    mov rdi, req
    lea rsi, [email_name]
    lea rdx, [email]
    call Request.form
    mov rdi, req
    lea rsi, [message_name]
    lea rdx, [message]
    call Request.form
    pop rdi
    call ContactPage.validate
    lea rsi, [sent_path]
    test rax, rax
    jz .redirect
    mov [problem], rax
    lea rdi, [contact_problem_page]
    mov rsi, req
    mov rdx, res
    call Page.handle
    jmp .done
.redirect:
    mov rdi, res
    call Response.redirect
.done:
endview

view ContactPage.render_form
    cmp qword [problem], 0
    je .form
    open "p", 'class="notice problem" role="alert"'
    output [problem]
    close "p"
.form:
    open "form", 'class="fields" method="post" action="/contact"'
    element "label", "Your email address", 'for="email"'
    raw '<input id="email" name="email" type="email" maxlength="254" autocomplete="email" required value="'
    lea rax, [email]
    output rax
    raw '">'
    element "label", "Message", 'for="message"'
    raw '<textarea id="message" name="message" rows="7" maxlength="2000" required>', 10
    lea rax, [message]
    output rax
    close "textarea"
    element "button", "Send message", 'class="button"'
    close "form"
endview

view ContactPage.body
    open "section", 'class="panel"'
    element "h1", "Contact"
    mov rdi, req
    lea rsi, [sent_name]
    lea rdx, [sent]
    call Request.parameter
    test eax, eax
    jz .introduction
    element "p", "Thanks, your message was sent. I will reply by email.", 'class="notice" role="status"'
.introduction:
    mov rdi, req
    call Session.user
    test rax, rax
    jz .anonymous
    element "p", "Send me a message and I will reply to your email address."
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call ContactPage.render_form
    jmp .done
.anonymous:
    element "p", "Log in with Discord to send me a message, or find me on GitHub."
    open "div", 'class="actions"'
    element "a", "Log in", 'class="button" href="/login"'
    element "a", "GitHub", 'class="button quiet" href="https://github.com/Pixako-oss"'
    close "div"
.done:
    close "section"
endview

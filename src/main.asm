%include "website.inc"

%define DEFAULT_PORT 8080

router site_router, missing_page
server site_server, site_router, LOOPBACK

section .text

global _start
_start:
    mov rdi, rsp
    mov esi, DEFAULT_PORT
    call Arguments.port
    test eax, eax
    jz .usage
    mov [site_server + Server.port], rax
    route site_router, "/", home_page
    route site_router, "/about", about_page
    route site_router, "/greet", greet_page
    route site_router, "/style.css", stylesheet
    lea rdi, [site_server]
    call Server.run
    jmp .exit
.usage:
    print "usage: website [port from 1 to 65535]", 10
    mov eax, 1
.exit:
    mov edi, eax
    system exit

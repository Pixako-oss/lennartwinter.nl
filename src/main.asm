%include "website.inc"

%define DEFAULT_PORT 8080

router site_router, missing_page
server site_server, site_router, LOOPBACK

string env_path, ".env"
string host_name, "HOST"

section .text

method Website.configure
    sub rsp, 24
    lea rsi, [env_path]
    call Env.load
    lea rdi, [host_name]
    mov rsi, rsp
    call Env.get
    test eax, eax
    jz .done
    mov rdi, rsp
    lea rsi, [site_server + Server.address]
    call Address.parse
.done:
    add rsp, 24
    ret

method Website.migrate
    call Database.is_configured
    test eax, eax
    jz .done
    lea rdi, [User.model_object]
    call Model.migrate
    lea rdi, [Session.model_object]
    call Model.migrate
    lea rdi, [Message.model_object]
    call Model.migrate
    call Database.close
.done:
    ret

method Website.add_routes
    route site_router, "/", home_page
    route site_router, "/projects", projects_page
    route site_router, "/blog", blog_page
    route site_router, "/contact", contact_page
    route site_router, "/contact", contact_submit, Method.post
    route site_router, "/admin", admin_page
    route site_router, "/login", login_page
    route site_router, "/account", account_page
    route site_router, "/auth/discord", login_start
    route site_router, "/auth/discord/callback", login_callback
    route site_router, "/logout", logout, Method.post
    route site_router, "/style.css", stylesheet
    route site_router, "/favicon.ico", favicon
    route site_router, "/favicon.png", large_icon
    route site_router, "/apple-touch-icon.png", touch_icon
    lea rdi, [sky]
    lea rsi, [site_router]
    call TileMap.register
    lea rdi, [site_router]
    jmp Blog.register

global _start
_start:
    mov rbx, rsp
    mov rdi, rbx
    mov esi, DEFAULT_PORT
    call Arguments.port
    test eax, eax
    jz .usage
    mov [site_server + Server.port], rax
    mov rdi, rbx
    call Website.configure
    call Website.migrate
    call Website.add_routes
    lea rdi, [site_server]
    call Server.run
    jmp .exit
.usage:
    print "usage: website [port from 1 to 65535]", 10
    mov eax, 1
.exit:
    mov edi, eax
    system exit

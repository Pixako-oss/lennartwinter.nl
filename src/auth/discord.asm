%include "website.inc"

string client_id_name, "DISCORD_CLIENT_ID"
string client_secret_name, "DISCORD_CLIENT_SECRET"
string redirect_uri_name, "DISCORD_REDIRECT_URI"

buffer form, 4096
buffer authorization, 1024
buffer answer, 65536
buffer access_token, 512
buffer Discord.identifier, 32
buffer Discord.username, 256
buffer Discord.display_name, 256

section .bss

client_id: resb String_size
client_secret: resb String_size
redirect_uri: resb String_size

section .text

%macro setting 2
    lea rdi, [%1]
    lea rsi, [%2]
    call Env.get
    test eax, eax
    jz .done
%endmacro

%macro append 1+
    lea rdi, [form]
    literal rsi, %1
    call Buffer.append_string
%endmacro

%macro append_encoded 1
    lea rdi, [form]
    lea rsi, [%1]
    call Url.encode
%endmacro

%macro option 2
    literal rdi, %1
    lea rsi, [%2]
    call Http.option
%endmacro

method Discord.is_configured
    setting client_id_name, client_id
    setting client_secret_name, client_secret
    setting redirect_uri_name, redirect_uri
    lea rdi, [redirect_uri]
    literal rsi, "https://"
    call String.starts_with
    mov [Cookie.secure], rax
    call Database.is_configured
.done:
    ret

method Discord.authorize_url
    push rbx
    mov rbx, rdi
    lea rdi, [form]
    call Buffer.clear
    append "https://discord.com/oauth2/authorize?response_type=code&scope=identify&client_id="
    append_encoded client_id
    append "&redirect_uri="
    append_encoded redirect_uri
    append "&state="
    append_encoded rbx
    lea rax, [form]
    pop rbx
    ret

method Discord.send
    literal rdi, "user-agent"
    literal rsi, "DiscordBot (https://lennartwinter.nl, 1.0)"
    call Http.option
    lea rdi, [answer]
    call Buffer.clear
    lea rdi, [answer]
    jmp Http.send

method Discord.exchange_code
    push rbx
    mov rbx, rdi
    lea rdi, [form]
    call Buffer.clear
    append "grant_type=authorization_code&code="
    append_encoded rbx
    append "&redirect_uri="
    append_encoded redirect_uri
    append "&client_id="
    append_encoded client_id
    append "&client_secret="
    append_encoded client_secret
    xor eax, eax
    cmp qword [form + Buffer.overflow], 0
    jne .done
    literal rdi, "https://discord.com/api/v10/oauth2/token"
    call Http.begin
    option "data", form
    call Discord.send
    test eax, eax
    jz .done
    lea rdi, [answer]
    literal rsi, "access_token"
    lea rdx, [access_token]
    call Json.text
.done:
    pop rbx
    ret

method Discord.read_profile
    lea rdi, [answer]
    literal rsi, "id"
    lea rdx, [Discord.identifier]
    call Json.text
    test eax, eax
    jz .done
    lea rdi, [answer]
    literal rsi, "username"
    lea rdx, [Discord.username]
    call Json.text
    test eax, eax
    jz .done
    lea rdi, [answer]
    literal rsi, "global_name"
    lea rdx, [Discord.display_name]
    call Json.text
    cmp qword [Discord.display_name + String.length], 0
    jne .named
    lea rdi, [Discord.display_name]
    lea rsi, [Discord.username]
    call Buffer.append_string
.named:
    mov eax, 1
.done:
    ret

method Discord.fetch_profile
    call Discord.exchange_code
    test eax, eax
    jz .done
    lea rdi, [authorization]
    literal rsi, "Authorization: Bearer "
    call Buffer.append_string
    lea rdi, [authorization]
    lea rsi, [access_token]
    call Url.encode
    literal rdi, "https://discord.com/api/v10/users/@me"
    call Http.begin
    option "header", authorization
    call Discord.send
    test eax, eax
    jz .done
    call Discord.read_profile
.done:
    ret

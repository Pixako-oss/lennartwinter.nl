%include "website.inc"

string ogg_type, "audio/ogg"
string wave_type, "audio/wav"

audio quiet_audio, ogg_type, "assets/audio/ambience-7.ogg"
audio list_audio, ogg_type, "assets/audio/ambience-1.ogg"
audio reading_audio, ogg_type, "assets/audio/ambience-2.ogg"
audio missing_audio, ogg_type, "assets/audio/ambience-5.ogg"
audio entrance_audio, ogg_type, "assets/audio/login-start.ogg"
audio login_audio, ogg_type, "assets/audio/login-loop.ogg"
audio status_audio, ogg_type, "assets/audio/status.ogg"
audio finale_audio, ogg_type, "assets/audio/finale.ogg"
audio prompt_audio, wave_type, "assets/audio/prompt.wav"
audio accept_audio, wave_type, "assets/audio/accept.wav"
audio deny_audio, wave_type, "assets/audio/deny.wav"

section .rodata

align 8, db 0
Audio.table:
istruc HandlerTable
    at HandlerTable.handle, dq Audio.handle
    at HandlerTable.stateless, dq 1
iend

section .text

view Audio.handle
    mov rax, [self + Audio.type]
    mov [res + Response.type], rax
    lea rax, [self + Audio.content]
    mov [res + Response.body], rax
    mov rsi, req
    mov rdx, res
    call CachedAsset.allow
endview

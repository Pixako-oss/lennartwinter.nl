%include "website.inc"

section .rodata

align 8, db 0
CachedAsset.table:
istruc HandlerTable
    at HandlerTable.handle, dq CachedAsset.handle
    at HandlerTable.stateless, dq 1
iend

section .text

view CachedAsset.allow
    mov rdi, res
    literal rsi, "Cache-Control"
    literal rdx, "public, max-age=604800"
    literal rax, "public, max-age=31536000, immutable"
    cmp qword [req + Request.query + String.length], 0
    cmovne rdx, rax
    call Response.header
endview

view CachedAsset.handle
    call CachedAsset.allow
    mov rdi, self
    mov rsi, req
    mov rdx, res
    call Asset.handle
endview

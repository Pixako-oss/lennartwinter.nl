%macro sitepage 1
section .rodata
align 8, db 0
%1.table:
istruc PageTable
    at PageTable.base, dq Page.handle
    at PageTable.head, dq SitePage.head
    at PageTable.header, dq SitePage.header
    at PageTable.body, dq %1.body
    at PageTable.footer, dq SitePage.footer
iend
%endmacro

extern SitePage.head
extern SitePage.header
extern SitePage.footer

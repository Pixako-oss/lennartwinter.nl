%macro sitepage 1-2 SitePage.handle
section .rodata
align 8, db 0
%1.table:
istruc PageTable
    at PageTable.base, dq %2
    at PageTable.head, dq SitePage.head
    at PageTable.header, dq SitePage.header
    at PageTable.body, dq %1.body
    at PageTable.footer, dq SitePage.footer
iend
%endmacro

%macro titled_page 6
%strcat dutch_title %4, " | Lennart Winter"
%strcat english_title %5, " | Lennart Winter"
%strcat german_title %6, " | Lennart Winter"
translation %%title, dutch_title, english_title, german_title
[section .data]
align 8, db 0
%1: dq %2, %3, %%title
__SECT__
%endmacro

extern SitePage.handle
extern SitePage.head
extern SitePage.header
extern SitePage.footer

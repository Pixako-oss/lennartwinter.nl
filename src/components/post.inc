struc Post
    .base resb Page_size
    .route resb Route_size
    .heading resq 1
    .date resq 1
    .summary resq 1
    .content resq 1
endstruc

%macro post 9
global %1
string %%path, %2
string %%date, %3
%strcat dutch_title %4, " | Lennart Winter"
%strcat english_title %5, " | Lennart Winter"
%strcat german_title %6, " | Lennart Winter"
translation %%title, dutch_title, english_title, german_title
translation %%heading, %4, %5, %6
translation %%summary, %7, %8, %9
[section .data]
align 8, db 0
%1: dq Post.table, Status.ok, %%title, 0, %%path, %1, 0, %%heading, %%date, %%summary, %1.content
__SECT__
%endmacro

%macro post 7
post %1, %2, %3, %4, %5, %5, %6, %7, %7
%endmacro

%macro post 5
post %1, %2, %4, %3, %3, %3, %5, %5, %5
%endmacro

extern Post.table
extern Post.preview

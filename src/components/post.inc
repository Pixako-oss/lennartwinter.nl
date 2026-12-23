struc Post
    .base resb Page_size
    .route resb Route_size
    .heading resq 1
    .date resq 1
    .summary resq 1
    .content resq 1
endstruc

%macro post 5
global %1
string %%path, %2
string %%title, %3, " | Lennart Winter"
string %%heading, %3
string %%date, %4
string %%summary, %5
[section .data]
align 8, db 0
%1: dq Post.table, Status.ok, %%title, 0, %%path, %1, 0, %%heading, %%date, %%summary, %1.content
__SECT__
%endmacro

extern Post.table
extern Post.preview

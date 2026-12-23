%macro cached_asset 2
section .rodata
align 8, db 0
%1: dq CachedAsset.table, %2, %%content, %1.end - %%content
%%content:
%endmacro

extern CachedAsset.table
extern CachedAsset.allow

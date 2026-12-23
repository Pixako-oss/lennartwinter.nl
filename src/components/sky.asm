%include "website.inc"

%define TILE_COUNT 15

string tile_type, "image/avif"

%macro tile 1
%defstr tile_name %1
%strcat tile_file "assets/sky/", tile_name, ".avif"
%strcat tile_path "/sky/", tile_name, ".avif"
string %%path, tile_path
[section .rodata]
%%image: incbin tile_file
%%end:
align 8, db 0
%%asset: dq CachedAsset.table, tile_type, %%image, %%end - %%image
__SECT__
    dq 0, %%path, %%asset, 0
%endmacro

section .data

align 8, db 0
tiles:
%assign index 0
%rep TILE_COUNT
tile index
%assign index index + 1
%endrep

sky: dq TileMap.table, tiles, TILE_COUNT

struc TileMap
    .base resb Component_size
    .routes resq 1
    .count resq 1
endstruc

extern TileMap.table
extern TileMap.register
extern sky

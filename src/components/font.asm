%include "website.inc"

string font_type, "font/woff2"

cached_asset heading_font, font_type
    incbin "assets/fonts/vt323.woff2"
endasset heading_font

cached_asset text_font, font_type
    incbin "assets/fonts/tiny5.woff2"
endasset text_font

%include "website.inc"

string ico_type, "image/x-icon"
string png_type, "image/png"

cached_asset favicon, ico_type
    incbin "assets/icons/favicon.ico"
endasset favicon

cached_asset large_icon, png_type
    incbin "assets/icons/favicon.png"
endasset large_icon

cached_asset touch_icon, png_type
    incbin "assets/icons/apple-touch-icon.png"
endasset touch_icon

string webp_type, "image/webp"

cached_asset star_image, webp_type
    incbin "assets/icons/star.webp"
endasset star_image

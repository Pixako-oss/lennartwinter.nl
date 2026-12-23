%include "website.inc"

string script_type, "text/javascript; charset=utf-8"

cached_asset sound_script, script_type
    incbin "assets/scripts/sound.js"
endasset sound_script

cached_asset navigation_script, script_type
    incbin "assets/scripts/loader.js"
    incbin "assets/scripts/navigation.js"
    incbin "assets/scripts/flight.js"
    incbin "assets/scripts/main.js"
endasset navigation_script

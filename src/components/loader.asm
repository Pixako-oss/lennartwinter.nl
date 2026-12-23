%include "website.inc"

section .text

view Loader.render
    raw '<div class="loader" aria-hidden="true"><div class="orbit"></div></div><noscript><style>.loader{display:none}</style></noscript>'
endview

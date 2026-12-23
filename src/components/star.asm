%include "website.inc"

%defstr asset_version ASSET_VERSION

section .text

view Star.render
    raw '<img class="star" alt="" width="512" height="512" src="/star.webp?v=', asset_version, '">'
endview

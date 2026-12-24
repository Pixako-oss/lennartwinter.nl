%include "website.inc"

%defstr asset_version ASSET_VERSION

section .text

view Sound.render
    raw '<button class="account sound" type="button" aria-label="'
    say "Geluid", "Sound", "Ton"
    raw '" aria-pressed="false" data-version="', asset_version, '">'
    raw '<svg width="18" height="14" viewBox="0 0 9 7" shape-rendering="crispEdges" aria-hidden="true"><path d="M0 2h1v3H0zM1 2h1v3H1zM2 1h1v5H2zM3 0h1v7H3z"/>'
    raw '<path class="waves" d="M5 2h1v3H5zM7 1h1v5H7z"/><path class="cross" d="M5 2h1v1H5zM7 2h1v1H7zM6 3h1v1H6zM5 4h1v1H5zM7 4h1v1H7z"/></svg></button>'
    raw '<script src="/sound.js?v=', asset_version, '"></script>'
endview

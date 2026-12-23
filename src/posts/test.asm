%include "website.inc"

post test_post, "/blog/test-post", "test", "2026-12-23", "test"

section .text

view test_post.content
    element "p", "test"
endview

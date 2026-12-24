%include "website.inc"

post test_post, "/blog/test-post", "2026-12-23", "test", "test", "test", "test", "test", "test"

section .text

view test_post.content
    element "p", "test"
endview

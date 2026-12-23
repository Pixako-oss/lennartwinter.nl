%include "website.inc"

post second_post, "/blog/second-test-post", "Second test post", "2026-12-23", "Another test post, so the list has more than one."

section .text

view second_post.content
    element "p", "This is another test post. It is here to show how the list looks with more than one post."
endview

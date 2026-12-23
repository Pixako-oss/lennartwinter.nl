%include "website.inc"

post test_post, "/blog/test-post", "Test post", "2026-12-23", "A first test post to see how the blog looks."

section .text

view test_post.content
    element "p", "This is a test post to see how a blog post looks on its own page. Replace this text with a real story."
    element "h2", "A heading inside a post"
    element "p", "Every post is its own file, so it can use headings, links and any other markup."
endview

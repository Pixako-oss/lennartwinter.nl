%include "website.inc"

sitepage ProjectsPage
page projects_page, ProjectsPage.table, Status.ok, "Projects | Lennart Winter"

project phponly_project, "phponly", "2024-11-06", "A lightweight PHP web framework made for developing web applications with ease whilst not taking a performance hit like with Laravel.", "https://github.com/SaturnHosting/Phponly"
project cpponly_project, "cpponly", "2026-12-09", "A C++ web framework with routing, views, forms, sessions, MySQL models and background jobs. Its command line tool creates, builds and runs projects.", "https://github.com/Pixako-oss/cpponly"

section .text

view ProjectsPage.body
    open "section", 'class="page"'
    element "h1", "Projects"
    render phponly_project
    render cpponly_project
    close "section"
endview

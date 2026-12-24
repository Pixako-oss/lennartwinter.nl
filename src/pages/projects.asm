%include "website.inc"

sitepage ProjectsPage
titled_page projects_page, ProjectsPage.table, Status.ok, "Projecten", "Projects", "Projekte"

project phponly_project, "phponly", "2024-11-06", "https://github.com/SaturnHosting/Phponly", "Een lichtgewicht PHP-webframework waarmee je met gemak webapplicaties ontwikkelt, zonder in te leveren op prestaties zoals bij Laravel.", "A lightweight PHP web framework made for developing web applications with ease whilst not taking a performance hit like with Laravel.", "Ein leichtgewichtiges PHP-Webframework, mit dem sich Webanwendungen mühelos entwickeln lassen, ohne Leistungseinbußen wie bei Laravel."
project cpponly_project, "cpponly", "2026-12-09", "https://github.com/Pixako-oss/cpponly", "Een C++-webframework met routing, views, formulieren, sessies, MySQL-modellen en achtergrondtaken. De bijbehorende opdrachtregeltool maakt, bouwt en start projecten.", "A C++ web framework with routing, views, forms, sessions, MySQL models and background jobs. Its command line tool creates, builds and runs projects.", "Ein C++-Webframework mit Routing, Views, Formularen, Sitzungen, MySQL-Modellen und Hintergrundjobs. Das zugehörige Kommandozeilentool erstellt, baut und startet Projekte."

section .text

view ProjectsPage.body
    open "section", 'class="page"'
    phrase "h1", "Projecten", "Projects", "Projekte"
    render phponly_project
    render cpponly_project
    close "section"
endview

This is a latex template that outputs a pdf resembling University of Toronto's Word thesis template (https://guides.library.utoronto.ca/thesis/formatting). It contains 
- title
- abstract
- acknowledgment
- table of contents
- list of tables
- list of figures
- list of abbreviations
- data chapters with Nature-style citations (can be changed)
- bibliography
- appendices

This short document provides examples for figures, tables, and citations. This template uses XeLaTex because I had Chinese characters in my Acknowledgment section. You may use other compilers with Overleaf (just remember to comment out CJK-related lines in ut-thesis.cls)

In this template, figures stay at the bottom of each page, and words would flow around it. For full-page images, package "afterpage" will make your life easier.

If you compile locally with MikTex and your main file is called "main.tex", remember to run "biber main" and then compile twice. Otherwise, the citations may not be recognized properly.

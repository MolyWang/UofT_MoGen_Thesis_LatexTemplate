% =====================================================================
%  ut-thesis.cls
%  University of Toronto thesis class (SGS format rules)
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ut-thesis}[2025/01/01 University of Toronto thesis class]

% ---------------------------------------------------------------------
%  BASE CLASS
% ---------------------------------------------------------------------
\LoadClass[12pt,letterpaper,oneside]{book}

% ---------------------------------------------------------------------
%  PACKAGES (XeLaTeX)
% ---------------------------------------------------------------------
\RequirePackage{fontspec}
\RequirePackage{xeCJK}

\setmainfont{Times New Roman}
\setsansfont{Arial}
\setCJKmainfont{FandolKai-Regular}
\setCJKsansfont{FandolKai-Regular}
\setCJKmonofont{FandolKai-Regular}

\RequirePackage{setspace}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{caption}
\RequirePackage{hyperref}
\RequirePackage{url}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{float}
% \floatplacement{figure}{H}
\RequirePackage{wrapfig}

% ---------------------------------------------------------------------
%  FLOAT PLACEMENT LIMITS
% ---------------------------------------------------------------------
\renewcommand{\bottomfraction}{0.9}
\renewcommand{\textfraction}{0.05}
\renewcommand{\floatpagefraction}{0.6}
\renewcommand{\topfraction}{0.9}
\setcounter{topnumber}{2}
\setcounter{bottomnumber}{2}
\setcounter{totalnumber}{4}

% ---------------------------------------------------------------------
%  PAGE SIZE AND MARGINS
% ---------------------------------------------------------------------
\geometry{
  letterpaper,
  left=1.25in,
  right=0.75in,
  top=0.75in,
  bottom=0.75in,
  includehead=false,
  includefoot=false
}

% ---------------------------------------------------------------------
%  LINE SPACING & LINE BREAKING
% ---------------------------------------------------------------------
\onehalfspacing
\setlength{\parindent}{0pt}
\setlength{\parskip}{12pt}
\raggedright
\hyphenpenalty=10000
\exhyphenpenalty=0
\tolerance=9999
\emergencystretch=3em

\newenvironment{longquote}
  {\begin{singlespace}\begin{quote}}
  {\end{quote}\end{singlespace}}

% ---------------------------------------------------------------------
%  PAGE NUMBERING: bottom-centre, no header rule
% ---------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{\thepage}
\renewcommand{\headrulewidth}{0pt}

% ---------------------------------------------------------------------
%  HYPERREF SETUP
% ---------------------------------------------------------------------
\hypersetup{
  colorlinks=true,
  linkcolor=black,
  citecolor=black,
  urlcolor=blue
}

% ---------------------------------------------------------------------
%  CAPTION FORMATTING (Figures & Tables)
% ---------------------------------------------------------------------
\DeclareCaptionLabelFormat{boldlabel}{#1 #2}
\captionsetup{
  format=plain,
  singlelinecheck=false,
  justification=raggedright,
  font={normalsize,stretch=1},
  labelfont=bf,
  textfont=normalfont,
  labelsep=space
}

% ---------------------------------------------------------------------
%  OBJECT 1: FRONT-MATTER HEADING
% ---------------------------------------------------------------------
\newcommand{\thesisfrontheading}[1]{%
  \clearpage
  \thispagestyle{fancy}%
  \phantomsection
  \begingroup
  \centering
  {\normalfont\sffamily\fontsize{16}{20}\selectfont\bfseries #1\par}%
  \endgroup
}

% ---------------------------------------------------------------------
%  OBJECT 2: SECTION / SUBSECTION / SUBSUBSECTION / PARAGRAPH
% ---------------------------------------------------------------------
\makeatletter

\renewcommand{\section}{\@ifstar{\@ssection}{\@nsection}}
\newcommand{\@ssection}[1]{%
  \clearpage
  \thispagestyle{fancy}%
  \noindent{\normalfont\sffamily\fontsize{16}{16}\selectfont #1\par}%
}
\newcommand{\@nsection}[2][]{%
  % \clearpage
  \thispagestyle{fancy}%
  \refstepcounter{section}%
  \addcontentsline{toc}{section}{\protect\numberline{\thesection}#2}%
  \noindent{\normalfont\sffamily\fontsize{16}{16}\selectfont \thesection\quad #2\par}%
}

\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}{12pt}{0.1pt}%
  {\normalfont\sffamily\fontsize{14}{14}\selectfont}}
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}{12pt}{0.1pt}%
  {\normalfont\sffamily\fontsize{14}{14}\selectfont}}
\renewcommand{\paragraph}{\@startsection{paragraph}{4}{\z@}{12pt}{0.1pt}%
  {\normalfont\sffamily\fontsize{14}{14}\selectfont}}
\renewcommand{\subparagraph}{\@startsection{subparagraph}{5}{\z@}{12pt}{0.1pt}%
  {\normalfont\sffamily\fontsize{14}{14}\selectfont}}

\setcounter{secnumdepth}{5}
\renewcommand{\theparagraph}{\thesubsubsection.\arabic{paragraph}}
\renewcommand{\thesubparagraph}{\theparagraph.\arabic{subparagraph}}

% ---------------------------------------------------------------------
%  OBJECT 3: CHAPTER HEAD
% ---------------------------------------------------------------------
\renewcommand{\@makechapterhead}[1]{%
  \begingroup
  \centering
  {\normalfont\sffamily\fontsize{16}{20}\selectfont\bfseries Chapter \thechapter\par}%
  \vspace{0.5em}%
  {\normalfont\sffamily\fontsize{16}{20}\selectfont\bfseries #1\par}%
  \endgroup
  \vspace{1em}%
}

\renewcommand{\@makeschapterhead}[1]{%
  \begingroup
  \centering
  {\normalfont\sffamily\fontsize{16}{20}\selectfont\bfseries #1\par}%
  \endgroup
  \vspace{1em}%
}

% ---------------------------------------------------------------------
%  METADATA
% ---------------------------------------------------------------------
\newcommand{\@degree}{}
\newcommand{\@department}{}
\newcommand{\@thesisyear}{}
\newcommand{\degree}[1]{\renewcommand{\@degree}{#1}}
\newcommand{\department}[1]{\renewcommand{\@department}{#1}}
\newcommand{\thesisyear}[1]{\renewcommand{\@thesisyear}{#1}}

\renewcommand{\title}[1]{\gdef\@title{#1}}
\renewcommand{\author}[1]{\gdef\@author{#1}}

% ---------------------------------------------------------------------
%  TITLE PAGE
% ---------------------------------------------------------------------
\newcommand{\maketitlepage}{%
  \begin{titlepage}
    \centering
    \vspace*{1in}
    {\fontsize{18}{22}\selectfont\bfseries \@title \par}
    \vspace{1.5in}
    by\\
    \vspace{1in}
    {\large \@author \par}
    \vspace{1in}
    A thesis submitted in conformity with the requirements\\
    for the degree of \@degree\\
    \@department\\
    University of Toronto\\
    \vspace{1in}
    \copyright\ Copyright by \@author\ \@thesisyear
  \end{titlepage}
}

% ---------------------------------------------------------------------
%  ABSTRACT
% ---------------------------------------------------------------------
\newenvironment{abstract}
  {%
    \clearpage%
    \thispagestyle{fancy}%
    \begingroup
    \centering
    {\sffamily\fontsize{16}{20}\selectfont \@title\par}%
    \vspace{0.5em}%
    \@author\par
    \vspace{0.5em}%
    \@degree\\
    \@department\\
    University of Toronto\\
    \@thesisyear\par
    \vspace{1em}%
    \endgroup
    \noindent{\sffamily\fontsize{16}{20}\selectfont\bfseries Abstract\par}%
    \phantomsection%
    \addcontentsline{toc}{chapter}{Abstract}%
    \begin{spacing}{2}%
  }
  {\end{spacing}}

% ---------------------------------------------------------------------
%  TOC / LOF / LOT FORMATTING (non-bold, 1.5 spacing)
% ---------------------------------------------------------------------
\renewcommand{\l@chapter}[2]{%
  \@dottedtocline{0}{0em}{1.5em}{\normalfont #1}{#2}%
}
\renewcommand{\l@section}[2]{%
  \@dottedtocline{1}{1.5em}{2.3em}{\normalfont #1}{#2}%
}
\renewcommand{\l@subsection}[2]{%
  \@dottedtocline{2}{3.8em}{3.2em}{\normalfont #1}{#2}%
}

% List of Figures: "Figure 1.1 title" (non-bold)
\renewcommand{\l@figure}[2]{%
  \begingroup
    \let\oldnumberline\numberline
    \renewcommand{\numberline}[1]{\oldnumberline{Figure ##1}}%
    \@dottedtocline{1}{0em}{6.5em}{\normalfont #1}{#2}%
  \endgroup
}

% List of Tables: "Table 1.1 title" (non-bold)
\renewcommand{\l@table}[2]{%
  \begingroup
    \let\oldnumberline\numberline
    \renewcommand{\numberline}[1]{\oldnumberline{Table ##1}}%
    \@dottedtocline{1}{0em}{5.5em}{\normalfont #1}{#2}%
  \endgroup
}

\AtBeginDocument{%
  \renewcommand{\tableofcontents}{%
    \thesisfrontheading{Table of Contents}%
    \addcontentsline{toc}{chapter}{Table of Contents}%
    \begingroup\onehalfspacing\@starttoc{toc}\endgroup
  }%
  \renewcommand{\listoftables}{%
    \thesisfrontheading{List of Tables}%
    \addcontentsline{toc}{chapter}{List of Tables}%
    \begingroup\onehalfspacing\@starttoc{lot}\endgroup
  }%
  \renewcommand{\listoffigures}{%
    \thesisfrontheading{List of Figures}%
    \addcontentsline{toc}{chapter}{List of Figures}%
    \begingroup\onehalfspacing\@starttoc{lof}\endgroup
  }%
}

\makeatother

% ---------------------------------------------------------------------
%  ACKNOWLEDGMENTS & COPYRIGHT
% ---------------------------------------------------------------------
\newenvironment{acknowledgments}
  {\thesisfrontheading{Acknowledgments}%
   \addcontentsline{toc}{chapter}{Acknowledgments}}
  {}

\newenvironment{copyrightacknowledgments}
  {\thesisfrontheading{Copyright Acknowledgments}%
   \addcontentsline{toc}{chapter}{Copyright Acknowledgments}}
  {}

% ---------------------------------------------------------------------
%  LIST OF ABBREVIATIONS
% ---------------------------------------------------------------------
\newcommand{\listofabbreviations}{%
  \thesisfrontheading{List of Abbreviations}%
  \addcontentsline{toc}{chapter}{List of Abbreviations}%
}

\newcommand{\abbr}[2]{%
  \noindent\makebox[\textwidth][l]{#1\dotfill #2}\par
}

\newenvironment{abbreviations}
  {\par\begingroup\setlength{\parskip}{12pt}}
  {\par\endgroup}

% ---------------------------------------------------------------------
%  BIBLIOGRAPHY HELPER
% ---------------------------------------------------------------------
% \newcommand{\thesisbibliography}[1]{%
%   \bibliographystyle{plain}%
%   \bibliography{#1}%
%   \addcontentsline{toc}{chapter}{References}%
% }

\newcommand{\thesisbibliography}[1]{%
  \clearpage
  \thesisfrontheading{References}%
  \addcontentsline{toc}{chapter}{References}%
  \printbibliography[heading=none]%
}

% ---------------------------------------------------------------------
%  APPENDICES
% ---------------------------------------------------------------------
\newcommand{\appendicesheading}{%
  \thesisfrontheading{Appendices}%
  \addcontentsline{toc}{chapter}{Appendices}%
}

\makeatletter
\newcounter{appendixitem}

\newcommand{\appendixitem}[2]{%
  \ifnum\value{appendixitem}=0\else\par\fi
  \refstepcounter{appendixitem}%
  \noindent Appendix #1.\arabic{appendixitem}: #2\par
}
\makeatother

\endinput
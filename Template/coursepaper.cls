\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{./Template/coursepaper}[2025/05/08 v1.0 Course Paper Template]

% 加载key value options
\RequirePackage{xkeyval}

% 定义文档类选项
\def\approval{0}
\def\colortitle{0}
\def\secret{0}
\DeclareOption{color}{\def\colortitle{1}}

% 将文档类其他参数传递给ctexbook
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% 加载ctexbook文档类
\LoadClass[a4paper,UTF8,zihao=-4,fontset=none]{ctexbook}

% 加载原模板相关宏包
\RequirePackage{notoccite}
\RequirePackage{hyperref}
\RequirePackage{fancyhdr}
\RequirePackage{ifthen}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{multirow}
\newcommand{\tabincell}[2]{\begin{tabular}{@{}#1@{}}#2\end{tabular}}
\RequirePackage{lscape}
\RequirePackage{algorithm}
\RequirePackage{algorithmic}
\floatname{algorithm}{算法}  
\renewcommand{\algorithmicrequire}{\textbf{输入:}}  
\renewcommand{\algorithmicensure}{\textbf{输出:}}

% 引入双语图表标题
\RequirePackage[list=off]{bicaption}
\RequirePackage{subcaption}
\captionsetup{font={bf},bi-slc=0}
\captionsetup[figure][bi-first]{name=图,labelsep=quad,labelfont={rm,bf,small},font={rm,bf,small}}
\captionsetup[figure][bi-second]{name=Figure,labelsep=quad,labelfont={rm,bf,small},font={rm,bf,small}}
\captionsetup[table][bi-first]{name=表,labelsep=quad,labelfont={rm,bf,small},font={rm,bf,small}}
\captionsetup[table][bi-second]{name=Table,labelsep=quad,labelfont={rm,bf,small},font={rm,bf,small}}

% 页边距设置
\RequirePackage{geometry}
\geometry{a4paper,papersize={21cm,29.7cm}}
\geometry{left=2.5cm,right=2.5cm,top=2.75cm,bottom=3cm,headsep=0.32cm,footskip=1cm}

% 课程论文信息命令
\newcommand\coursename[1]{\def\@coursename{#1}}
\newcommand\instructor[1]{\def\@instructor{#1}}
\newcommand\department[1]{\def\@department{#1}}
\renewcommand\author[1]{\def\@author{#1}}
\newcommand\studentid[1]{\def\@studentid{#1}}
\renewcommand\title[1]{\def\@title{#1}}
\newcommand\submitdate[1]{\def\@submitdate{#1}}

% 创建课程论文封面
\renewcommand{\maketitle}{
  \begin{titlepage}
    \begin{center}
      % 学校名称（可选择加入校徽）- 增大图片尺寸
      \includegraphics[width=10cm]{./Template/Components/Images/SCU_TITLE_BW}
      \vspace{1.5cm}
      
      % 增大课程论文标题字号
      {\zihao{1}\heiti\bfseries 课程论文\par}
      \vspace{2cm}
      
      % 增大论文题目字号
      {\zihao{2}\heiti\bfseries\@title\par}
      \vspace{3cm}
      
      % 适当增大信息条目字号
      {\heiti\zihao{-3}课程名称：\underline{\makebox[7cm]{\@coursename}}\par}
      \vspace{0.8cm}
      
      {\heiti\zihao{-3}院系名称：\underline{\makebox[7cm]{\@department}}\par}
      \vspace{0.8cm}
      
      {\heiti\zihao{-3}指导教师：\underline{\makebox[7cm]{\@instructor}}\par}
      \vspace{0.8cm}
      
      {\heiti\zihao{-3}学生姓名：\underline{\makebox[7cm]{\@author}}\par}
      \vspace{0.8cm}
      
      {\heiti\zihao{-3}学\hspace{2em}号：\underline{\makebox[7cm]{\@studentid}}\par}
      
      \vfill
      {\zihao{3}\@submitdate\par}
    \end{center}
  \end{titlepage}
}

% 保留原模板中摘要、目录等核心功能
% 中文摘要环境
\newenvironment{CHSabstract}
{
  \chapter{摘\hspace{1em}要}
  \zihao{-4}
}
{
  \vspace{1em}\par
  \textbf{关键词：}\@keywords
  \cleardoublepage
}

% 英文摘要环境
\newenvironment{ENGabstract}
{
  \chapter{\textbf{Abstract}}
  \zihao{-4}
}
{
  \vspace{1em}\par
  \textbf{Keywords:} \@ENGkeywords
  \cleardoublepage
}

% 目录生成
\newcommand{\maketoc}{
  \cleardoublepage
  \tableofcontents
  \thispagestyle{fancy}
}

% 参考文献环境
\newenvironment{reference}
{
  \bibliographystyle{gbt7714-numerical}
  \cleardoublepage
  \zihao{5}
}{}

% 页眉页脚设置
\newcommand{\makefancyhdr}{
  \pagestyle{fancy}
  \fancyhf{}
  \renewcommand{\headrulewidth}{0.8pt}
  \fancyhead[CE]{\zihao{-5}\songti\@title}
  \fancyhead[CO]{\zihao{-5}\songti\leftmark}
  \fancyfoot[CO,CE]{\zihao{-5}\thepage}
}

% 定义关键词
\newcommand\keywords[1]{\def\@keywords{#1}}
\newcommand\ENGkeywords[1]{\def\@ENGkeywords{#1}}

\endinput
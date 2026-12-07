<div align="center">

# Unixal — Browser-Native Unix Terminal &amp; Bash Lab Studio
### *Zero-Backend, 100% Offline Unix/Linux Terminal Simulator with Virtual Filesystem, Built-In `nano`/`vi` Editor &amp; Bash Script Runner*

**Why "Unixal"?** The name **Unixal** is a blend of **Unix** + Termin**al** (*"Unix Terminal"*) — a clean, distraction-free browser-native Unix shell built for practicing commands, file permissions, pipelines, and shell scripting anywhere with zero installation.

---

[![Runtime](https://img.shields.io/badge/Shell-Browser_Bash_Simulator-FF7F3F?style=for-the-badge&logo=gnu-bash&logoColor=white)](index.html)
[![Editor](https://img.shields.io/badge/Editor-nano_%7C_vi_Built--In-4FD1C5?style=for-the-badge&logo=linux&logoColor=white)](index.html)
[![Offline](https://img.shields.io/badge/Mode-100%25_Offline_Client--Side-10B981?style=for-the-badge)](index.html)
[![Labs](https://img.shields.io/badge/Lab_Manual-CSE2508_(Labs_1--15)-8B5CF6?style=for-the-badge)](index.html)
[![Deployment](https://img.shields.io/badge/Deployed-GitHub%20Pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)](https://meer-md-shoaib.github.io/Unixal/)

<br/>

<!-- Quick Action Buttons -->
<p align="center">
  <a href="https://meer-md-shoaib.github.io/Unixal/">
    <img src="https://img.shields.io/badge/🚀_Launch_Unixal-Live_Terminal-FF7F3F?style=for-the-badge&labelColor=131722" alt="Launch Unixal" />
  </a>
  &nbsp;&nbsp;
  <a href="https://github.com/meer-md-shoaib/Unixal/actions">
    <img src="https://img.shields.io/badge/⚙️_CI%2FCD-GitHub_Pages-10B981?style=for-the-badge&labelColor=0F291E" alt="GitHub Actions" />
  </a>
  &nbsp;&nbsp;
  <a href="https://github.com/meer-md-shoaib/Unixal/stargazers">
    <img src="https://img.shields.io/badge/⭐_Star_Repository-GitHub-F59E0B?style=for-the-badge&labelColor=1E1B18" alt="Star Repository" />
  </a>
</p>

</div>

---

## 📌 Table of Contents

- [💡 Overview &amp; Why Unixal?](#-overview--why-unixal)
- [🎯 The Terminal Experience](#-the-terminal-experience)
- [✨ Key Features &amp; Capabilities](#-key-features--capabilities)
- [🏗️ System Architecture &amp; Execution Pipeline](#️-system-architecture--execution-pipeline)
- [🔄 Interactive Execution Workflow](#-interactive-execution-workflow)
- [🧪 Built-In UNIX &amp; Shell Scripting Lab Suite (Labs 1–15)](#-built-in-unix--shell-scripting-lab-suite-labs-115)
- [🛠️ Technology Stack](#️-technology-stack)
- [📂 Project Directory Structure](#-project-directory-structure)
- [🚀 Run Locally &amp; GitHub Pages Deployment](#-run-locally--github-pages-deployment)

---

## 💡 Overview &amp; Why Unixal?

Practicing for UNIX and shell scripting lab exams usually requires booting a heavy VMware/VirtualBox Ubuntu image or installing WSL—making quick revision on phones, lab machines, or locked-down browsers inconvenient:

- **What "Unixal" Means:** **Unixal** combines **Unix** and Termin**al** (*"Unix Terminal"*), delivering an authentic command-line and Bash scripting sandbox right inside any browser tab.
- **Zero Installation &amp; 100% Offline:** Ships as a self-contained static HTML/CSS/JS app with an in-memory virtual filesystem—no backend, no Docker, no internet required after page load.
- **Real Scripting Workflow:** Create scripts using the built-in `nano` or `vi` editor, grant execute permissions with `chmod +x script.sh`, and run `./script.sh` with interactive `read` prompts.

> [!TIP]
> **Quick Start Inside Unixal:** Type `cd labs && ls` to explore all preloaded sample datasets (`marks.txt`, `employee.txt`, `cities.txt`, `pricelist.txt`, `payroll.txt`) and Lab 3–15 shell scripts ready to run or edit.

---

## 🎯 The Terminal Experience

**Unixal** pairs a crisp, full-height dark terminal workspace (`#0B0E14` / `#10131B`) with responsive Quick Command chips, a live Cheat Sheet, and an inline `nano`/`vi` editor overlay—adapting cleanly across widescreen desktops, tablets, and mobile screens.

> *"Open the browser. Practice real Unix. Pass your lab exam."*

---

## ✨ Key Features &amp; Capabilities

<table>
  <tr>
    <td width="50%">
      <h3>🐚 Full Shell Parser &amp; Virtual Filesystem</h3>
      <ul>
        <li><b>Shell Operators:</b> Supports single/double quotes, backslash escapes, globs (<code>*</code>, <code>?</code>), pipes (<code>|</code>), redirections (<code>&gt;</code>, <code>&gt;&gt;</code>, <code>&lt;</code>), and chaining (<code>;</code>, <code>&amp;&amp;</code>, <code>||</code>).</li>
        <li><b>In-Memory VFS:</b> Safe sandboxed directory tree under <code>/home/student</code> (<code>~</code>) with permissions, timestamps, and zero risk to your host OS.</li>
        <li><b>Interactive Input:</b> Supports <code>cat &gt; file.txt</code> with <code>Ctrl+D</code> (EOF), <code>rm -i</code> confirmations, and <code>Ctrl+C</code> abort.</li>
      </ul>
    </td>
    <td width="50%">
      <h3>📝 Built-In <code>nano</code> / <code>vi</code> &amp; Bash Runner</h3>
      <ul>
        <li><b>Inline Text Editor:</b> Open any file with <code>nano file.sh</code> or <code>vi file.sh</code>, save with <code>Ctrl+O</code>, and exit with <code>Ctrl+X</code>.</li>
        <li><b>Permission Enforcement:</b> <code>./script.sh</code> checks the owner execute bit (<code>chmod +x</code> or <code>chmod 755</code>), while <code>bash script.sh</code> runs directly.</li>
        <li><b>Bash Control Flow:</b> Executes <code>if/elif/else/fi</code>, <code>while</code> (incl. <code>done &lt; file</code>), C-style <code>for (( ... ))</code>, <code>for ... in "$@"</code>, <code>case ... esac</code>, <code>$(( ... ))</code>, and <code>$( ... )</code>.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%">
      <h3>🔎 UNIX Filters, Text &amp; Disk Utilities</h3>
      <ul>
        <li><b>Navigation &amp; Files:</b> <code>pwd</code>, <code>ls</code> (<code>-l</code>, <code>-a</code>, <code>-lh</code>), <code>cd</code> (<code>-</code>, <code>~</code>, <code>..</code>), <code>tree</code>, <code>mkdir -p</code>, <code>rmdir</code>, <code>touch</code>, <code>rm</code>, <code>cp</code>, <code>mv</code>, <code>find</code>, <code>file</code>, <code>stat</code>, <code>cmp</code>.</li>
        <li><b>Text &amp; Math:</b> <code>cat -n</code>, <code>more</code>/<code>less</code>, <code>head</code>, <code>tail</code>, <code>wc</code>, <code>grep</code>/<code>fgrep</code>, <code>sort -k</code>, <code>uniq -c</code>, <code>cut -d -f -c</code>, <code>tr</code>, <code>rev</code>, <code>awk</code>, <code>bc -l</code>, <code>printf</code>, <code>nl</code>, <code>tee</code>.</li>
        <li><b>Disk &amp; System:</b> <code>dd</code>, <code>hexdump</code>, <code>df -h/-T</code>, <code>du -sh</code>, <code>ulimit -a</code>, <code>cal</code>, <code>who</code>, <code>whoami</code>, <code>id</code>, <code>uname -a</code>, <code>hostname</code>.</li>
      </ul>
    </td>
    <td width="50%">
      <h3>⚡ Ergonomic Practice &amp; Cheat Tools</h3>
      <ul>
        <li><b>Tab Autocomplete &amp; History:</b> Press <code>Tab</code> to complete commands or nested file paths, and <code>↑</code> / <code>↓</code> to cycle command history (<code>Ctrl+L</code> to clear).</li>
        <li><b>Built-In Docs:</b> Run <code>help</code>, <code>man &lt;cmd&gt;</code>, <code>man -k &lt;keyword&gt;</code>, <code>cheat</code>, or <code>tips</code> anytime inside the terminal.</li>
        <li><b>Responsive Two-Pane UI:</b> Full-height CSS Grid on desktop with clickable Quick Command pills and stacked mobile/tablet layout.</li>
      </ul>
    </td>
  </tr>
</table>

---

## 🏗️ System Architecture &amp; Execution Pipeline

```text
+-------------------------------------------------------------------------+
|                       Unixal Browser UI (index.html)                    |
|  +----------------------------------+  +-----------------------------+  |
|  |   Terminal & Inline Editor       |  |   Practice Companion        |  |
|  |  - #terminal (output & prompts)  |  |  - #quickChips (1-click)    |  |
|  |  - #cmdInput (Tab, ↑/↓, ^C, ^L)  |  |  - #cheatSheet (scrollable) |  |
|  |  - #editorOverlay (nano / vi)    |  |  - Exam Tips & ~/labs/ info |  |
|  +----------------+-----------------+  +-----------------------------+  |
+-------------------|-----------------------------------------------------+
                    v
+-------------------------------------------------------------------------+
|                   Shell Parser & Pipeline Engine                        |
|  - tokenizeAsync(): quotes, escapes, $vars, $((arith)), $(cmdSub)       |
|  - splitChains() / splitPipeline(): ;, &&, ||, |, <, >, >>, globs (* ?) |
+-------------------+-----------------------------------------------------+
                    v
+-----------------------------------+-------------------------------------+
|   Built-In Command Registry       |   Mini-Bash Script Interpreter      |
|  - ls, cd, grep, fgrep, sort, cut |  - if/elif/else/fi & [ ... ] tests  |
|  - dd, df, du, ulimit, stat, cmp  |  - while (done < file), for, case   |
|  - bc -l, awk, tr, rev, nano, vi  |  - async read / IFS=':' read -r     |
+-------------------+---------------+-------------------------------------+
                    v
+-------------------------------------------------------------------------+
|              In-Memory Virtual Filesystem (/home/student)               |
|  ~/labs/ (22 Lab scripts + datasets), ~/Documents/, ~/projects/, ~/.bashrc
+-------------------------------------------------------------------------+
```

---

## 🔄 Interactive Execution Workflow

| Step | Stage | Component | What Happens |
|:---:|---|---|---|
| **1** | **Boot &amp; Seed** | `boot()` | Initializes the virtual filesystem under `/home/student` (`~`), seeds `~/labs/` with Lab 1–15 files, and renders `#quickChips` &amp; `#cheatSheet`. |
| **2** | **Edit / Create** | `openEditor()` (`nano`/`vi`) or `cat &gt; file` | Write or edit shell scripts in the inline editor (`Ctrl+O` save, `Ctrl+X` exit) or interactively via `cat &gt; file` (`Ctrl+D` EOF). |
| **3** | **Parse &amp; Pipe** | `tokenizeAsync()` &amp; `execShellLine()` | Expands quotes, variables, globs, command substitutions, redirections (`&gt;`, `&gt;&gt;`, `&lt;`), and multi-stage pipes (`\|`). |
| **4** | **Permissions** | `cmd_chmod()` &amp; `runScriptFile()` | `./script.sh` verifies owner execute permission (`x`); `chmod +x script.sh` or `chmod 755 script.sh` enables direct execution. |
| **5** | **Interactive Run** | `execScriptBlock()` &amp; `requestLineInput()` | Executes loops, conditionals, `bc` math, and pauses cleanly at `read` prompts until you enter input or press `Ctrl+C`. |

---

## 🧪 Built-In UNIX &amp; Shell Scripting Lab Suite (Labs 1–15)

Everything in `~/labs/` is pre-seeded for hands-on exam revision:

| Lab | Topic | Included Commands / Scripts in `~/labs/` |
|:---:|---|---|
| **Lab 1** | Basic File &amp; Directory Operations | `pwd`, `ls -l/-a/-lh`, `mkdir -p`, `cd`, `touch`, `cp`, `mv`, `rm`, `rmdir`, `cat -n`, `more`/`less`, `head`, `tail`, `wc`, `find`, `file`, `cal`, `who`, `whoami`, `uname -a`, `hostname`, `history -c`, `man -k` |
| **Lab 2** | Text Filters &amp; System Limits | `wc -l/-w/-c/-m`, `sort -n/-r/-k`, `cut -d -f/-c`, `grep -i/-v/-n/-c`, `dd`, `hexdump`, `df -h/-T`, `du -sh/--max-depth=1`, `ulimit -a/-n/-u/-f` (`marks.txt`, `employee.txt`) |
| **Lab 3** | GCD and LCM | `gcd.sh`, `lcm.sh` |
| **Lab 4** | Prime Numbers | `prime_basic.sh`, `prime_efficient.sh` |
| **Lab 5** | Number Palindrome | `reverse_num.sh`, `palindrome_num.sh` |
| **Lab 6** | Maximum and Minimum | `minmax.sh`, `maxmin_find.sh` |
| **Lab 7** | String Processing | `count_vowels.sh`, `string_palindrome.sh` |
| **Lab 8** | Menu-Driven Interest | `menu_interest.sh` (Simple &amp; Compound Interest via `bc -l`) |
| **Lab 9** | File Content Analysis | `analyze.sh` (manual line/word/char count + `stat`/`ls -l` + `awk`) |
| **Lab 10** | Payroll System | `create_payroll.sh`, `display_payroll.sh` (`payroll.txt`, `printf`, `IFS=':' read`) |
| **Lab 11** | Conditional Programs | `evenodd.sh`, `calculator.sh` (`case` statement) |
| **Lab 12** | Statistical Calculations | `mean.sh`, `stddev.sh` (`bc -l` with `sqrt()`) |
| **Lab 13** | Pattern Matching | `grep` regex vs `fgrep` / `grep -F` fixed-string (`cities.txt`, `pricelist.txt`) |
| **Lab 14** | File &amp; Number Operations | `factorial.sh`, `compare_perms.sh` (`file_a.txt`, `file_b.txt`) |
| **Lab 15** | Advanced Integration | `file_properties.sh`, `menu_integration.sh` (`tail`, `cmp`, `uniq`, `rm -i`) |

---

## 🛠️ Technology Stack

| Layer | Technology | Purpose |
|---|---|---|
| **UI &amp; Layout** | Vanilla HTML5 / CSS3 Grid | Zero-dependency, responsive two-column dark terminal and sidebar |
| **Shell &amp; Interpreter** | Vanilla ES6+ JavaScript | Async command pipeline, Bash control-flow runner, and `bc`/`awk`/`grep` implementations |
| **Text Editor** | Built-in `#editorOverlay` | Inline `nano` and `vi` buffer editing with `Ctrl+O` save and `Ctrl+X` exit |
| **Local Launchers** | `run.bat` &amp; `run.sh` | One-click local HTTP server via Python (`http://localhost:8000/index.html`) |
| **CI/CD Hosting** | [GitHub Actions &amp; Pages](.github/workflows/deploy.yml) | Automated static deployment on every push to `main` |

---

## 📂 Project Directory Structure

```text
Unixal/
├── index.html                    # Complete Unixal terminal UI, VFS, nano/vi editor & Bash runner
├── run.bat                       # Windows one-click local server launcher
├── run.sh                        # macOS/Linux one-click local server launcher
├── .github/
│   └── workflows/
│       └── deploy.yml            # GitHub Actions workflow deploying to GitHub Pages
└── README.md                     # Project documentation
```

---

## 🚀 Run Locally &amp; GitHub Pages Deployment

### 1. Open Directly (Zero Setup)

Since `index.html` is 100% self-contained with zero external dependencies, you can simply double-click `index.html` in your file explorer, or launch a local server:

```bash
git clone https://github.com/meer-md-shoaib/Unixal.git
cd Unixal
python -m http.server 8000
```

- **Windows:** Double-click `run.bat`
- **macOS / Linux:** `chmod +x run.sh && ./run.sh`

Then open **[http://localhost:8000/index.html](http://localhost:8000/index.html)** in your browser.

### 2. Automatic GitHub Pages Deployment

Every push to `main` triggers [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml), publishing the static site directly to:

**[https://meer-md-shoaib.github.io/Unixal/](https://meer-md-shoaib.github.io/Unixal/)**

---

<div align="center">

**🐧 Unixal — Unix + Terminal. Practice anywhere, zero install.**

Built by **[meer-md-shoaib](https://github.com/meer-md-shoaib)**

</div>

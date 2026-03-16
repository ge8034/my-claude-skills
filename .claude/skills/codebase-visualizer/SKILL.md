---

name: codebase-visualizer

description: 生成一个交互式可折叠的代码库树状可视化图。可在探索新仓库、理解项目结构或识别大型文件时使用。

allowed-tools: Bash(python:\*)

---



\# Codebase Visualizer



Generate an interactive HTML tree view that shows your project's file structure with collapsible directories.



\## Usage



Run the visualization script from your project root:



```bash

python ~/.claude/skills/codebase-visualizer/scripts/visualize.py .

```



This creates `codebase-map.html` in the current directory and opens it in your default browser.



\## What the visualization shows



\- \*\*Collapsible directories\*\*: Click folders to expand/collapse

\- \*\*File sizes\*\*: Displayed next to each file

\- \*\*Colors\*\*: Different colors for different file types

\- \*\*Directory totals\*\*: Shows aggregate size of each folder


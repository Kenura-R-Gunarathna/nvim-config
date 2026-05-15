# Neovim Custom Commands & Shortcuts

This file provides a summary of the custom configuration and standard Neovim commands for your setup.

## 🚀 Navigation & General
- **Leader Key**: `Space`
- **Escape Insert Mode**: `jk` or `Esc`
- **Open Dashboard**: `<leader>da`
- **Which-Key (Help Menu)**: Wait a second after pressing a key or press `<leader>` to see available shortcuts.
- **Dismiss Notifications**: `<leader>nd`

## 📂 File Management
- **Toggle Explorer**: `<leader>e` (Neo-tree)
- **Find Files**: `<leader>ff` (Telescope)
- **Recent Files**: `<leader>fr` (Telescope)
- **Find Text**: `<leader>fg` (Live Grep)
- **New File**: `<leader>fn`
- **Save File**: `:w`
- **Quit**: `:q`

### Neo-tree (Explorer) Actions
*Hover over the explorer and press:*
- `a`: Add new file/folder
- `r`: Rename
- `d`: Delete
- `c`: Copy
- `m`: Move
- `?`: Show help

## ✂️ Editing (Copy, Paste, Delete)
Neovim is integrated with your system clipboard.

### Standard Normal Mode
- `yy`: Copy (Yank) entire line
- `y`: Copy selected text (in Visual mode)
- `dd`: Delete (Cut) entire line
- `d`: Delete selected text (in Visual mode)
- `p`: Paste after cursor
- `P`: Paste before cursor
- `x`: Delete single character
- `u`: Undo
- `<C-r>`: Redo

### Multi-Line Movement
- `J` (in Visual mode): Move selected lines **Down**
- `K` (in Visual mode): Move selected lines **Up**

## 🛠️ IntelliJ-like Advanced Features (NEW)
- **Search Everywhere**: `Shift+Shift` (Simulated via Telescope `find_files`)
- **Structure Panel**: `<leader>s` (Aerial - lists all classes/methods)
- **Refactor Menu**: `<leader>re` (Extract variable, method, etc.)
- **Git Status (Full UI)**: `<leader>gs` (Neogit)
- **Git Diff View**: `<leader>gd` (Diffview)
- **Unit Testing**: 
    - `<leader>tn`: Run nearest test
    - `<leader>tf`: Run current file
    - `<leader>ts`: Show test summary
- **Task Runner (Build Tools)**: `<leader>rt` (Overseer - runs Make, Ninja, npm, etc.)

## 💻 LSP & Code Intelligence
- **Hover/Docs**: `K`
- **Go to Definition**: `gd`
- **Code Action (Quick Fix)**: `<leader>ca`
- **Rename Symbol**: `<leader>rn`
- **Diagnostics (Error List)**: `<leader>xx`
- **Breadcrumbs**: Interactive bar at the top (Clickable with mouse)

## 🐞 Debugging (DAP)
- **Start/Continue**: `<F5>`
- **Step Over**: `<F10>`
- **Step Into**: `<F11>`
- **Toggle Breakpoint**: `<leader>b`
- **Debug UI**: Automatically opens on start

## 🖥️ Terminal
- **Toggle Floating Terminal**: `<C-t>`
- **Inside Terminal**:
    - `jk` or `Esc`: Enter Normal mode (to scroll/copy)
    - `<C-h/j/k/l>`: Move to adjacent windows

## 🖱️ Mouse Support
- **Ctrl + Left-Click**: Go to Definition (Just like IntelliJ/VS Code)
- **Right-Click**: Context menu (Inspect, Definition, Paste, etc.)
- **Left-Click**: Select text / Navigate breadcrumbs
- **Scroll**: Normal scrolling

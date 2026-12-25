# Neovim setup

A small Neovim config with standard Vim shortcuts, line numbers, syntax highlighting, and two-space indentation by default for JavaScript, TypeScript, JSX, and TSX. The file tree uses the bundled netrw explorer. JavaScript, TypeScript, Vue, Markdown, and JSON use the bundled syntax highlighting with the Retrobox color scheme.

## Try it

Use Neovim 0.12 or newer with Git installed. On first launch, Neovim's package manager installs Telescope, Plenary, Gitsigns, and CodeDiff. Install ripgrep (`rg`) for project text search. On Linux and macOS, CodeDiff uses `curl` or `wget` to download its diff library.

From this folder, run `nvim -u ./init.lua`. To try it from a project folder, pass the full path to `init.lua` instead.

Type `:Lexplore` and press Enter to toggle the file tree on the left. Use `j` and `k` to move and Enter to open a file or expand a folder. Run `:Tutor` for an interactive introduction to Vim editing.

## Complete commands

Type `:Lexpl` or `:Tele` to see matching commands as you type. Press `Tab` to complete a match, then Enter to run the command. On versions without native suggestions as you type, press `Tab` to bring up completion.

## Search with Telescope

Open Neovim from your project directory so Telescope searches there. Press `Esc` to enter Normal mode before using these shortcuts. The default leader key is the backslash. File and text searches exclude `node_modules` at any depth.

| Shortcut | Command | Action |
| --- | --- | --- |
| `\ff` | `:Telescope find_files` | Find a file by name |
| `\fg` | `:Telescope live_grep` | Search text across files using ripgrep |
| `\fb` | `:Telescope buffers` | Switch to an open buffer |

## Review changes across a branch

From a Git project, use one of these commands to open a changed-file list and side-by-side diffs. Replace `origin/main` with your branch's target.

| Command | Changes shown |
| --- | --- |
| `:CodeDiff origin/main...HEAD` | Committed changes since the branch diverged |
| `:CodeDiff origin/main...` | Branch changes including local edits |
| `:CodeDiff` | Local staged and unstaged changes |

Press `n` for the next file, `p` for the previous file, and `q` to close the review.

## Compare with the last Git commit

Open a tracked file and run `:vertical Gitsigns diffthis HEAD` to compare the current buffer side by side with the latest commit on your branch. The comparison includes unsaved edits. Use `]c` and `[c` to jump between changes. Close the comparison pane with `Ctrl-w` then `c`.

## Install on another computer

Find Neovim's config directory with `:echo stdpath('config')`. Copy `init.lua` there, creating the directory if needed. On Linux and macOS it usually lives at `~/.config/nvim`. On Windows it usually lives at `%LOCALAPPDATA%\nvim`.

If you already use an `init.lua` or `init.vim`, back it up before replacing it. Start Neovim normally to load the config.

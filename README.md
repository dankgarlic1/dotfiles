# dotfiles

My setup for macOS. It covers the shell (zsh), the terminal multiplexer (tmux), the editor (Neovim with LazyVim), and git.

This repo is a **bare git repo**. Every file stays in its real place in `~`. The repo uses no symlinks and no extra tools.

<p align="center">
  <img src=".readme/tmux.gif" alt="A tmux session with split panes, a new window, and the Dracula status bar" width="760">
</p>

## What is inside

| File | What it does |
| --- | --- |
| `.zshrc` | Oh My Zsh, aliases, functions, and the default editor |
| `.tmux.conf` | The prefix key, key bindings, plugins, and the Dracula theme |
| `.gitconfig` | `delta` diffs, `nvim` as the editor, and signed commits |
| `.config/nvim/` | A LazyVim setup with the tmux navigator plugin |
| `.local/bin/frappe-workspace` | A script that starts my Frappe session in tmux |

## Tools

Install these with [Homebrew](https://brew.sh):

```sh
brew install neovim tmux eza bat git-delta ripgrep fzf lazygit gh
brew install --cask font-jetbrains-mono-nerd-font
```

Also install [Oh My Zsh](https://ohmyz.sh). Set `JetBrainsMono Nerd Font` as the font in your terminal. Without a Nerd Font, the icons show as empty boxes.

## tmux

The prefix key is `Ctrl+Space`. Press it twice to send a real `Ctrl+Space` to the program in the pane.

| Keys | Action |
| --- | --- |
| `prefix` `v` | Split side by side, in the current folder |
| `prefix` `x` | Split top and bottom, in the current folder |
| `prefix` `c` | New window, in the current folder |
| `prefix` `H` `J` `K` `L` | Resize the pane |
| `prefix` `r` | Reload the config |
| `Ctrl+h` `Ctrl+j` `Ctrl+k` `Ctrl+l` | Move between tmux panes and nvim splits |
| `prefix` `Ctrl+l` | Clear the screen |

With the nvim plugin `vim-tmux-navigator`, the same four keys also move between nvim splits. At the edge of nvim, the cursor goes to the next tmux pane:

<p align="center">
  <img src=".readme/nav.gif" alt="Ctrl+h and Ctrl+l move between nvim splits and a tmux pane" width="760">
</p>

In the rightmost pane, `Ctrl+l` wraps around to the leftmost pane. This is the default tmux behavior.

Other settings:

- The mouse is on.
- Windows start at number 1.
- Window numbers close the gap after you close a window.
- Pressing `Esc` has no delay. This helps in nvim.
- The scroll history holds 65,536 lines.

Plugins, with [tpm](https://github.com/tmux-plugins/tpm): `tmux-sensible`, `tmux-yank`, and the [Dracula](https://draculatheme.com) theme.

## Shell

| Name | What it does |
| --- | --- |
| `dot` | Runs git on this repo. See [How it works](#how-it-works). |
| `vim`, `v` | Start `nvim` |
| `ls`, `tree` | Run `eza` |
| `vrg PATTERN` | Search with `rg` and open the hits in the nvim quickfix list |
| `extract FILE` | Unpack an archive of any type |
| `tfrappe` | Start my Frappe tmux session |

<p align="center">
  <img src=".readme/shell.gif" alt="The ls, tree, bat, rg, and extract commands in the shell" width="760">
</p>

Other settings:

- `EDITOR` and `VISUAL` are `nvim`.
- `bat` uses the Dracula theme.
- `fzf` lists files with `rg`.
- Tab completion works for `dot`, like it works for `git`.
- Private settings go in `~/.aliases`. The repo does not track that file. The shell loads it when it exists.

## Git

- `delta` shows diffs, with line numbers and the Dracula colors.
- `nvim` is the editor. The commit editor shows the full diff.
- `git pull` only fast-forwards. It never makes a surprise merge commit.
- Moved lines have a different color from added lines.
- `git blame` shows relative dates.
- `git pick` is a short name for `cherry-pick -x`.
- Commits and tags are signed with GPG.

## How it works

<p align="center">
  <img src=".readme/how-it-works.svg" alt="The files in the home folder are tracked by a bare git repo in the dotfiles folder, which pushes to GitHub." width="760">
</p>

A normal git repo keeps its data in a `.git` folder next to the files. A bare repo keeps the data in a separate folder. Here that folder is `~/dotfiles`. The work tree is your whole home folder. So the files do not move, and no symlinks are needed.

The `dot` alias tells git where the data and the files are:

```sh
alias dot='git --git-dir=$HOME/dotfiles/ --work-tree=$HOME'
```

Use `dot` like you use `git`:

```sh
dot status
dot add ~/.zshrc
dot commit -m "Change the shell config"
dot push
```

### Rules for daily use

- **Add files by their full path.** Write `dot add ~/.zshrc`. Never write `dot add .` or `dot add -A`. The work tree is your whole home folder. These commands add every file in the current folder, and your folder may hold private files.
- **Check before you push.** Run `dot show --stat HEAD`. The list must hold only the files that you mean to share.
- **Add a new file with `-f`.** The repo ignores all new files by default, as a safety net. Write `dot add -f ~/.new-file`.

## Install on a new machine

1. Install the tools from the [Tools](#tools) section.

2. Clone the repo as a bare repo:

   ```sh
   git clone --bare https://github.com/dankgarlic1/dotfiles.git $HOME/dotfiles
   ```

3. Set the alias for this shell:

   ```sh
   alias dot='git --git-dir=$HOME/dotfiles/ --work-tree=$HOME'
   ```

4. Check out the files into `~`:

   ```sh
   dot checkout
   ```

   If git lists files that it would overwrite, move those files to a backup folder. Then run the command again.

5. Hide the untracked files, and turn on the safety net:

   ```sh
   dot config status.showUntrackedFiles no
   echo '*' >> ~/dotfiles/info/exclude
   ```

6. Install the tmux plugins:

   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```

   Start tmux, press `Ctrl+Space`, then press `Shift+i`.

7. Start `nvim` one time. LazyVim installs the plugins by itself.

8. Set up commit signing. Import your GPG key. Or turn signing off:

   ```sh
   git config --global commit.gpgsign false
   ```

## Credits

- The bare repo method follows [Ankush Menat's dotfiles](https://github.com/ankush/dotfiles).
- The colors come from the [Dracula](https://draculatheme.com) theme.
- The editor setup is [LazyVim](https://www.lazyvim.org).

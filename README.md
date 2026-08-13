# kali-setup

Automates setting up a fresh Kali install: apt packages + dotfiles, in one script.

## Usage

```bash
git clone https://github.com/absoumai/kali-setup.git
cd kali-setup
chmod +x install.sh
./install.sh
```

This will:
- Install every package listed in `packages.txt`
- Symlink the configs in `dotfiles/` into your home directory (existing files are backed up as `.bak.<timestamp>` before being replaced)
- Wire `~/.gitconfig.local` into your global git config for a few handy aliases

## Structure

```
install.sh              # main setup script
packages.txt             # apt packages to install, one per line
dotfiles/
  .zshrc                 # shell config + aliases
  .tmux.conf              # tmux config
  .gitconfig.local        # extra git aliases (st, co, br, lg)
```

## Customizing

- Add/remove lines in `packages.txt` for the tools you want.
- Edit files under `dotfiles/` to change your shell/tmux/git setup.
- Re-run `./install.sh` any time to apply changes.

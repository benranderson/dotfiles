# dotfiles

Personal macOS dotfiles and helper scripts.

## Setup

From the repository root, run:

```bash
chmod 755 makesymlinks.sh
./makesymlinks.sh
```

The script links each file in `dotfiles/` into your home directory as a hidden
file (for example, `dotfiles/zshrc` becomes `~/.zshrc`). Existing files at
those destinations are moved to `~/dotfiles_old/`.

## Contents

- `clear-caches.sh`: clears Homebrew, uv, Docker, prek, and npm caches.
- `gitconfig`: Git defaults and preferences.
- `update-tools.sh`: updates Homebrew, uv tools, pi, and global skills.
- `work.sh`: opens the work applications and workspaces.
- `zprofile`: initializes the Homebrew environment for Zsh login shells.
- `zshrc`: configures the Pure prompt, Zsh completions and plugins, and aliases.

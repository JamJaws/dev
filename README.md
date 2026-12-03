# dev

Shared Zsh settings and Git defaults.

## Zsh

From the checkout that holds your Brewfile and Antidote manifest, install the tools and link the manifest:

```sh
brew bundle
stow --target="${ZDOTDIR:-$HOME}" dotfiles
```

Add this line to your local `~/.zshrc` (or `$ZDOTDIR/.zshrc`), then source any private shell settings after it:

```zsh
source "$HOME/jamjaws/dev/.zshrc"
```

Open a new Zsh session. Antidote reads `.zsh_plugins.txt` from the Stow target. Homebrew’s completion directory is on `fpath` before `compinit` runs, so installed completions work for commands such as `kubectl` and its `k` alias. Use Ctrl-R for fzf history search or type part of a command and press ↑ for substring search.

Install Ghostty separately with `brew install --cask ghostty` if you use it as your terminal. When migrating from Powerlevel10k or zgenom, remove their initialization from your local `.zshrc`.

## Git

Include the shared defaults near the top of your local `~/.gitconfig`:

```gitconfig
[include]
    path = ~/jamjaws/dev/.gitconfig
```

Keep your email, signing key, signing format, and any directory-specific includes in that local file after the shared include.

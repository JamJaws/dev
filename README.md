# dev

Shared Zsh settings and Git defaults.

## Zsh

Add this line to your local `~/.zshrc` (or `$ZDOTDIR/.zshrc`), then source any private shell settings after it:

```zsh
source "$HOME/jamjaws/dev/.zshrc"
```

The shared config enables Zsh completion, including Homebrew completions for tools such as `kubectl` and its `k` alias. When installed, fzf provides Ctrl-R history search and Starship supplies the prompt.

To use Ghostty as your terminal, install it with `brew install --cask ghostty`.

## Git

Include the shared defaults near the top of your local `~/.gitconfig`:

```gitconfig
[include]
    path = ~/jamjaws/dev/.gitconfig
```

Keep your email, signing key, signing format, and any directory-specific includes in that local file after the shared include.

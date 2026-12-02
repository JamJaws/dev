# dev

My dev config files etc.

## Shell setup

With Homebrew on your `PATH`, run these commands from the repository root:

```sh
brew bundle
stow --target="$HOME" dotfiles
```

Stow links the Antidote plugin list to `~/.zsh_plugins.txt`. If you set `ZDOTDIR`, use that directory as the Stow target instead.

Add this line to your existing `~/.zshrc` (or `$ZDOTDIR/.zshrc`). Keep any machine-specific configuration after it.

```zsh
source "$HOME/jamjaws/dev/.zshrc"
```

Open a new Zsh session. Antidote installs the plugins on first use and caches the loader for later sessions. Edit `dotfiles/.zsh_plugins.txt` to change the list and run `antidote update` when you want to update the plugins. Starship supplies the prompt, fzf searches history with Ctrl-R, and Up/Down searches for commands containing the text you typed.

If you previously initialized Powerlevel10k or zgenom in your own `~/.zshrc`, remove those initialization lines when switching to this setup.

## git

Tell git where it can find gpg (fix for obsidian git to be able to commit).

Find gpg path:

```shell
type gpg
```

Configure git to use the full path:

```shell
git config --global gpg.program /usr/local/bin/gpg
```

## bindkey

To find bindkey run `cat` then type the button combination. 

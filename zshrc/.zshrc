eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
fastfetch --logo-type file-raw --logo <(fortune -s | cowsay -f eyes)
export GOPATH=$HOME/.local/share/go
export PATH="$HOME/.cargo/bin:$PATH"
alias lvim='NVIM_APPNAME=lazyvim nvim'
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
alias nwhim='NVIM_APPNAME=nwhimsy nvim'
alias og-nvim='NVIM_APPNAME=og-nvim nvim'

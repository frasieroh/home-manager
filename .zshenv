# This must be in zshenv since it must be executed before zprofile.
# This disables loading completions outselves. The completions plugin
# will take care of that for us.
export skip_global_compinit=1
export GPG_TTY=$(tty)
export PATH=$PATH:$HOME/go/bin

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

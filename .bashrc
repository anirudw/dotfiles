# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

eval "$(zoxide init --cmd cd bash)"

# pnpm
export PNPM_HOME="/home/stardust/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# Aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# change cd to zoxide
eval "$(zoxide init --cmd cd bash)"

# Git  aliases
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit -m'
alias gca='git commit -am'
alias gp='git push'

# Single command to stage all modified/new files and commit
gac() {
    git add -A && git commit -m "$*"
}

# ── Appearance ───────────────────────────────────────────────

# Colored output for common tools
alias ls='ls --color=auto --group-directories-first'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
export LESS='-R'

# Colors: exact gruvbox values from the VS Code theme (truecolor, ignores terminal palette)
__c_reset='\[\e[0m\]'
__c_user='\[\e[1;38;2;184;187;38m\]'     # #b8bb26 bold green  (user@host)
__c_dir='\[\e[1;38;2;250;189;47m\]'      # #fabd2f bold yellow (path)
__c_git='\[\e[38;2;211;134;155m\]'       # #d3869b pink        (git branch)

# Current git branch, if any
__git_branch() {
    local b
    b=$(git branch --show-current 2>/dev/null) && [ -n "$b" ] && printf ' (%s)' "$b"
}

# Prompt symbol: green on success, red on failure
__prompt_symbol() {
    if [ "$?" -eq 0 ]; then
        printf '\001\e[38;2;184;187;38m\002$\001\e[0m\002'    # #b8bb26 (green)
    else
        printf '\001\e[1;38;2;250;189;47m\002$\001\e[0m\002'    # #fb4934 (red)
    fi
}
# Two-line prompt:
#   user@host  ~/path (branch)
#   ❯
PS1="\n${__c_user}\u@\h${__c_reset}  ${__c_dir}\w${__c_reset}${__c_git}\$(__git_branch)${__c_reset}\n\$(__prompt_symbol) "


# ─────────────────────────────────────────────────────────────

eval "$(zoxide init --cmd cd bash)"

# pnpm
export PNPM_HOME="/home/stardust/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Aliases
alias ff='fastfetch'




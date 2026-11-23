# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

 # some more ls aliases
# alias ll='ls -alF'
# alias la='ls -A'
# alias l='ls -CF'
# alias ls='ls -alh'
# alias c='clear'
# alias rm='rm -i'
# alias cp='cp -i'
# alias mv='mv -i'
# alias cc='clear && pwd'
# alias h='history'
# alias cat='bat'
# alias ls='eza'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# ---- 小助手：在 Windows 里打开当前文件夹 ----
# 用法:  open          （打开当前目录）
#        open ~        （打开主目录）
alias open="/mnt/c/Windows/explorer.exe"

# >>> linux-kit >>>
# ---- 由 setup.sh 写入，可自由修改 ----

# 本地可执行文件目录（navi 装在 ~/.local/bin）
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) PATH="$HOME/.local/bin:$PATH" ;;
esac

# 交互式 shell 才加载这些，脚本/管道里不加载
if [[ $- == *i* ]]; then

  # vi 模式行编辑：Esc 进普通模式，k/j 翻历史，ciw 改词，Esc+v 进 vim 编辑整条命令
  set -o vi
  # ---- vi-insert 模式补回 readline 经典快捷键 ----
  # `set -o vi` 之后默认处在 vi-insert keymap，该 keymap 用 self-insert
  # 覆盖了几乎所有 C-x 组合键，导致下面的常用键全部失效。
  # 在插入模式下把它们绑回 emacs 风格的行为（vi-command 模式不受影响）。
  if [[ $- == *i* ]]; then
    bind -m vi-insert '"\C-a": beginning-of-line'      # 行首
    bind -m vi-insert '"\C-e": end-of-line'            # 行尾
    bind -m vi-insert '"\C-b": backward-char'          # 左移一格
    bind -m vi-insert '"\C-f": forward-char'           # 右移一格
    bind -m vi-insert '"\C-d": delete-char'            # 删除光标处字符
    bind -m vi-insert '"\C-h": backward-delete-char'   # 退格
    bind -m vi-insert '"\C-k": kill-line'              # 删到行尾
    bind -m vi-insert '"\C-u": unix-line-discard'      # 清空整行
    bind -m vi-insert '"\C-w": unix-word-rubout'       # 删前一个词
    bind -m vi-insert '"\C-l": clear-screen'           # 清屏
    bind -m vi-insert '"\C-r": reverse-search-history' # 反向搜历史
    bind -m vi-insert '"\C-t": transpose-chars'        # 交换两字符
  fi

  # Ubuntu 把 bat / fd 改成了 batcat / fdfind，这里给回常用名字
  command -v batcat >/dev/null 2>&1 && alias bat='batcat'
  command -v fdfind >/dev/null 2>&1 && alias fd='fdfind'

  # ---- ble.sh：语法高亮 + 自动建议 + 智能补全 ----
  # 必须放在最后 source，它会接管整个行编辑
  if [[ -f "$HOME/.local/share/blesh/ble.sh" ]]; then
    source -- "$HOME/.local/share/blesh/ble.sh"
  fi
fi

# <<< linux-kit <<<
export PATH="$HOME/lab/bin:$PATH"

# >>> 编辑器环境变量 >>>
# crontab -e / git commit / systemctl edit / visudo 等都会读这些
export EDITOR=vim
export VISUAL=vim
export PAGER=less
# man 页面用 less 分页（保持系统默认行为，不接管到 vim）
export MANPAGER='less -R'
export LESS='-R'
alias vi='vim'
# <<< starship 主题 <<<
command -v starship >/dev/null 2>&1 && eval "$(starship init bash)"

# <<< zoxide 配置 <<<
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
export _ZO_ECHO=1
export _ZO_EXCLUDE_DIRS="$HOME/.cache:/tmp:/var:/mnt/c/Windows"
export _ZO_MAXAGE=5000
#   >>>>>YAZI 配置 <<<<<
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

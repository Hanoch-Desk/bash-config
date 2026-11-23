# 让 ls 命令更安全，防止 rm -rf 误操作
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
# 人性化显示信息
alias df='df -h'
alias free='free -h'
alias find='fdfind'
alias cat='bat'
alias cc='clear'
# Better ls
alias ls='eza --icons auto'
# Detailed listing
alias ll='eza -lh --icons --git'
# Detailed listing including hidden files
alias la='eza -lah --icons auto --git'
# Tree view
alias tree='eza --tree --icons auto'
# Reuse ls completions for eza (avoids defining a separate completion function)
alias grep='rg --color=auto'
alias diff='diff --color=auto'

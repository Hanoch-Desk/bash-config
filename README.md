# bash-config

My bash configuration for WSL: `.bashrc` + `.bash_aliases` + `.profile`.

## Install

```sh
git clone https://github.com/Hanoch-Desk/bash-config.git ~/dotfiles/bash
ln -sf ~/dotfiles/bash/bashrc       ~/.bashrc
ln -sf ~/dotfiles/bash/bash_aliases ~/.bash_aliases
ln -sf ~/dotfiles/bash/profile      ~/.profile
exec bash      # 或新开一个终端

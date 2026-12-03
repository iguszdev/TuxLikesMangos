export TZ='CET-1CEST,M3.5.0,M10.5.0/3'
export EDITOR=vi PAGER=less LANG=C.UTF-8
if [ "$(id -u)" = 0 ]; then
	export PS1='\[\033[1;31m\]\u\[\033[0m\]@\[\033[1;33m\]\h\[\033[0m\]:\[\033[1;32m\]\w\[\033[0m\]# '
else
	export PS1='\[\033[1;33m\]\u\[\033[0m\]@\[\033[1;33m\]\h\[\033[0m\]:\[\033[1;32m\]\w\[\033[0m\]$ '
fi
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias la='ls -A'
alias grep='grep --color=auto'
alias ff='fastfetch'
alias ..='cd ..'
alias services='rc-status'

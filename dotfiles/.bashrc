#
# ~/.bashrc
#

[[ $- != *i* ]] && return

###############################################################################
# Configs
###############################################################################

[ -r /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion

alias ls='ls --color=auto'
alias grep='grep --colour=auto'
alias egrep='egrep --colour=auto'
alias fgrep='fgrep --colour=auto'

xhost +local:root > /dev/null 2>&1

complete -cf sudo

shopt -s expand_aliases

# Enable history appending instead of overwriting.  #139609
shopt -s histappend

# Hack to increase xterm fontsize
alias xterm='xterm -fa monaco -fs 10 -bg black -fg white'

#bash_history options
export HISTCONTROL='ignoreboth:erasedups'
export HISTSIZE='2000'
export HISTFILESIZE='2000'

#more readable colors in grep
export GREP_COLORS='fn=1;35'

#ls alias
alias la='ls -a'

# yaourt defaut editor
export VISUAL='vim'
export EDITOR="$VISUAL"

# Customize bash prompt
# NOTE: it sets $PSI and $PROMPT_COMMAND
source "$HOME/.prompt/bash-prompt"

stty sane

###############################################################################
# PATH exports
###############################################################################

export PATH="$HOME/.pyenv/bin:$PATH"
export PATH="$PATH:/usr/lib/git-core"

###############################################################################
# Aliases
###############################################################################

alias code=opencode
alias fd=fdfind

# gdb for segfaults
alias seg="gdb -ex run --args"

#
# # ex - archive extractor
# # usage: ex <file>
ex ()
{
  if [ -f $1 ] ; then
    case $1 in
      *.tar.bz2)   tar xjf $1   ;;
      *.tar.gz)    tar xzf $1   ;;
      *.tar.xz)    tar xf $1 ;;
      *.bz2)       bunzip2 $1   ;;
      *.rar)       unrar x $1     ;;
      *.gz)        gunzip $1    ;;
      *.tar)       tar xf $1    ;;
      *.tbz2)      tar xjf $1   ;;
      *.tgz)       tar xzf $1   ;;
      *.zip)       unzip $1     ;;
      *.Z)         uncompress $1;;
      *.7z)        7z x $1      ;;
      *.xz)        unxz $1      ;;
      *.tar.zst)   tar --zstd -xvf $1 ;;
      *)           echo "'$1' cannot be extracted via ex()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

function xo() {
	for f in "$@"
	do
		if ! test -a "$f"
		then
			echo "Not a file: '$f'" 1>&2
		else
			xdg-open "$f" >/dev/null 2>&1
		fi
	done
}
export -f xo

serve() { python -m http.server -d "${1:-.}"; }
pp() { python3 -c "print($@)"; }

mktags() {
	rm -f tags
	( find . -type f -name '*.[chSs]' -o -name '*.[hc]pp' -o -name '*.inc' -o -name '*.cc' -o -name '*.inc' -o -name '*.py' ) | tr \\n \\0 | xargs -0 ctags -a -f tags
}

docker_clean() {
	docker builder prune -f
	docker image prune -f
	docker container prune -f
}

# Automatically print git-status when cd-ing to a repository
function cd {
	builtin cd "$@" &&
	if test -d ".git" && test -z "$PROMPT_NOGIT"
	then
		local status="$(git -c color.status=always status)"
		if [[ ! "$status" =~ "nothing to commit, working tree clean" ]]
		then
			printf '%s\n' "$status"
		fi
	fi
}

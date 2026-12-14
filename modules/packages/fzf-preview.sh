#!/usr/bin/env bash

# based on: https://github.com/junegunn/fzf/blob/master/bin/fzf-preview.sh

if [[ $# -ne 1 ]]; then
	>&2 echo "usage: $0 FILENAME[:LINENO][:IGNORED]"
	exit 1
fi

file=${1/#\~\//$HOME/}

center=0
if [[ ! -r $file ]]; then
	if [[ $file =~ ^(.+):([0-9]+)\ *$ ]] && [[ -r ${BASH_REMATCH[1]} ]]; then
		file=${BASH_REMATCH[1]}
		center=${BASH_REMATCH[2]}
	elif [[ $file =~ ^(.+):([0-9]+):[0-9]+\ *$ ]] && [[ -r ${BASH_REMATCH[1]} ]]; then
		file=${BASH_REMATCH[1]}
		center=${BASH_REMATCH[2]}
	fi
fi

[[ $file = -* ]] && file=./$file

if [[ ! -f "$file" ]]; then
	echo "$file"
	exit
fi

type=$(file --brief --dereference --mime -- "$file")

if [[ ! $type =~ image/ ]]; then
	if [[ $type =~ =binary ]]; then
		file "$file"
		exit
	fi

	if command -v bat >/dev/null; then
		bat --style="${BAT_STYLE:-numbers}" --color=always --pager=never --highlight-line="${center:-0}" -- "$file"
		exit
	fi

	cat "$file"
	exit
fi

file "$file"

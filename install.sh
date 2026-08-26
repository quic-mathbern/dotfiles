#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

FORCE=0
if test "$1" == --force || test "$1" == -f
then
	FORCE=1
fi

error=0
link() {
    local from="$(realpath "$1")"
    local to="$2"
    local bname="$(basename $from)"
    if [ -a "$to" ] && [ $FORCE -eq 0 ]
    then
        if [ -h "$to" ] && [ "$(realpath "$to")" == "$from" ]
        then
            echo "$bname: already symlinked"
        else
            echo "ERROR: $to is already present, won't override it."
            error=1
        fi
    else
        rm -rf "$to"
        ln -s "$from" "$to"
        echo "$bname: installed"
    fi
}

cd "$SCRIPT_DIR/dotfiles"
for f in `ls`; do
    link "$f" "$HOME/.$f"
done
exit $error

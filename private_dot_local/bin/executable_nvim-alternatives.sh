#!/usr/bin/env bash
#
# Point the vi-family alternatives (vi, vim, view, ex, editor, ...) at Neovim.
#
# Ubuntu's `neovim` package registers itself for these names at priority 30, below Vim, so
# on `auto` Vim usually still wins. This sets each one to the package's own target:
#
#   vi, vim, editor                -> /usr/bin/nvim
#   ex, view, vimdiff, rview, rvim -> /usr/libexec/neovim/<name>  (wrappers passing -e/-R/-d)
#
# rview/rvim are registered on Ubuntu 24.04 (0.9.x) but dropped in later packages. Any
# name whose Neovim target isn't registered on this machine is skipped.

set -u

if ! command -v update-alternatives >/dev/null 2>&1; then
    echo "update-alternatives not found (not a Debian-based system?)" >&2
    exit 1
fi

sudo=()
[[ $EUID -ne 0 ]] && sudo=(sudo)

rc=0
for name in vi vim editor ex view vimdiff rview rvim; do
    case $name in
        vi | vim | editor) target=/usr/bin/nvim ;;
        *) target=/usr/libexec/neovim/$name ;;
    esac

    if ! update-alternatives --list "$name" 2>/dev/null | grep -qxF "$target"; then
        echo "skip  $name ($target is not a registered alternative)"
        continue
    fi

    if "${sudo[@]}" update-alternatives --set "$name" "$target" >/dev/null; then
        echo "set   $name -> $target"
    else
        echo "FAIL  $name -> $target" >&2
        rc=1
    fi
done

exit $rc

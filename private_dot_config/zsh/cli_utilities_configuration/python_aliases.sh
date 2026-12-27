#!/usr/bin/zsh

alias py.spec='py.test -p no:sugar --spec'

alias py.envclean='fd -H -I -t d --prune "^(__pycache__|\.mypy_cache|\.ruff_cache|\.pytest_cache|\.venv|\.tox|dist|_build)$|\.egg-info$" -X rm -rf; fd -H -I -t f -e pyc -X rm'

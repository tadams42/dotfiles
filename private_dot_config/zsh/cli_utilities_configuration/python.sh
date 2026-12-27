#!/usr/bin/zsh

# Make all python calls cache into ~/.cache
export PYTHONPYCACHEPREFIX=${XDG_CACHE_HOME}/pyc

export PYTHONBREAKPOINT="IPython.embed"
# export PYTHONPROFILEIMPORTTIME=1
# export PYTHONMALLOCSTATS=1

export IPYTHONDIR="$XDG_CONFIG_HOME/ipython"

# paddlex and paddlepaddle download their data into ~/.paddlex unless this variable is set
export PADDLE_PDX_CACHE_HOME="$HOME/.cache/paddlex"

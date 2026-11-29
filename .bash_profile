#!/bin/bash

#
# ~/.bash_profile
#

# .profile        → environment
# .bashrc         → interactive bash
# .bash_profile   → glue

# login bash only
[ -f ~/.profile ] && . ~/.profile

# Then source .bashrc in the end of ~/.profile

[[ -r ~/.bashrc ]] && source ~/.bashrc

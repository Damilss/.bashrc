# Configuring PATH to run with newer bash
eval "$(/opt/homebrew/bin/brew shellenv)"

# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/emilio/.docker/bin"

export BASH_SILENCE_DEPRECATION_WARNING=1
# End of Docker Desktop section.

# ~/.bash_profile
if [ -f ~/.bashrc ]; then
    source ~/.bashrc
fi


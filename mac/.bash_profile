# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/emilio/.docker/bin"
# End of Docker Desktop section.
# Keep your own lines OUTSIDE the Docker markers above: Docker Desktop
# rewrites everything between them and deletes anything you put there.

# Configuring PATH to run with newer bash
eval "$(/opt/homebrew/bin/brew shellenv)"

export BASH_SILENCE_DEPRECATION_WARNING=1

# ~/.bash_profile
if [ -f ~/.bashrc ]; then
    source ~/.bashrc
fi

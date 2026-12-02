# User executables
export PATH="$HOME/.local/bin:$PATH"

# Privacy: opt out of telemetry
export DO_NOT_TRACK=1               # generic opt-out that some CLIs honor
export HOMEBREW_NO_ANALYTICS=1      # Homebrew
export DISABLE_TELEMETRY=1          # Claude Code
export DISABLE_ERROR_REPORTING=1    # Claude Code

# Run Claude using the paid Anthropic service (PRESET MODEL, to change, remove flag)
# ( ) runs it in a subshell, so the unsets don't leak into your shell
claude-paid() (
    unset ANTHROPIC_API_KEY
    unset ANTHROPIC_BASE_URL
    unset ANTHROPIC_AUTH_TOKEN

    claude "$@"
)

# Run Claude using local Ollama
claude-local() {
    ANTHROPIC_BASE_URL="http://localhost:11434" \
    ANTHROPIC_AUTH_TOKEN="ollama" \
    ANTHROPIC_API_KEY="" \
    claude --model qwen3.8:27b-dflash2-nvfp4 "$@"
}


# ssh into raspberrypi.local
pi() { 
	ssh emilio@raspberrypi.local;
}

calpoly() {
    ssh escott15@linux1.csc.calpoly.edu 
}

tailscalepi() {
	tailscale ssh emilio@raspberrypi;
}

# Colored prompt: username@hostname directory $
PS1='\[\e[35m\]\u@\h\[\e[0m\] \[\e[32m\]\w\[\e[0m\] \$ '

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"

case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Docker
export PATH="$HOME/.docker/bin:$PATH"

# Node version management through fnm
if command -v fnm >/dev/null 2>&1; then
    eval "$(fnm env --use-on-cd --version-file-strategy=recursive)"
fi

# gcc_arm_embedded stuff for formula FSAE. The car uses arm none eabi so
# that's the set arm_gcc
export ARM_GCC="/Applications/ArmGNUToolchain/15.3.rel2/arm-none-eabi"
export PATH="$ARM_GCC/bin:$PATH"

# Raspberry Pi Pico SDK (pi-net-rescue firmware), pinned to 2.3.1 by
# pi-net-rescue/scripts/install-firmware-tooling.sh
export PICO_SDK_PATH="$HOME/pico/pico-sdk"

# Programmable Bash completion
BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
if [[ -r "$BREW_PREFIX/etc/profile.d/bash_completion.sh" ]]; then
    source "$BREW_PREFIX/etc/profile.d/bash_completion.sh"
fi
unset BREW_PREFIX

#!/bin/sh
# Bootstrap these dotfiles (and dotsync) on a new macOS or Linux machine.
#
#   sh -c "$(curl -fsSL https://raw.githubusercontent.com/bryaneaton/dotfiles/master/install.sh)"
#
#   DOTSYNC_ONLY=1 ...   only install ~/.local/bin/dotsync, leave other dotfiles alone
set -eu

repo=bryaneaton
bin="$HOME/.local/bin"
mkdir -p "$bin"
PATH="$bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

have() { command -v "$1" >/dev/null 2>&1; }

if ! have chezmoi; then
	if have brew; then
		brew install chezmoi
	else
		sh -c "$(curl -fsSL https://get.chezmoi.io)" -- -b "$bin"
	fi
fi

# dotsync's pre-commit hook refuses to commit without gitleaks.
if ! have gitleaks; then
	if have brew; then
		brew install gitleaks
	elif have pacman; then
		sudo pacman -S --needed --noconfirm gitleaks
	else
		echo "install.sh: install gitleaks manually, dotsync commits need it" >&2
	fi
fi

# --ssh so dotsync can push; falls back to https if no GitHub SSH key is set up.
if ssh -o BatchMode=yes -o ConnectTimeout=5 -T git@github.com </dev/null 2>&1 | grep -q 'successfully authenticated'; then
	set -- --ssh
else
	echo "install.sh: no GitHub SSH key, cloning over https (dotsync push needs credentials)" >&2
	set --
fi

if [ "${DOTSYNC_ONLY:-0}" = 1 ]; then
	chezmoi init "$@" "$repo"
	chezmoi apply "$bin/dotsync"
else
	chezmoi init --apply "$@" "$repo"
fi

git -C "$(chezmoi source-path)" config core.hooksPath .githooks

# Make sure ~/.local/bin is on PATH for zsh, macOS's default shell (fish config already adds it).
grep -qs '.local/bin' "$HOME/.zprofile" || printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >>"$HOME/.zprofile"

echo "install.sh: done. Open a new shell and run: dotsync -n"

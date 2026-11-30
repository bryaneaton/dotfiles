# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/).

```sh
chezmoi init --apply git@github.com:bryaneaton/dotfiles.git
```

New machine (macOS or Linux), installs chezmoi + gitleaks and applies everything:

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/bryaneaton/dotfiles/master/install.sh)"
```

Only want `dotsync`, not the rest of the dotfiles:

```sh
curl -fsSL https://raw.githubusercontent.com/bryaneaton/dotfiles/master/install.sh | DOTSYNC_ONLY=1 sh
```

Linux-only configs (hypr, waybar, gtk, systemd, ...) are skipped on macOS via
`.chezmoiignore`.

Secrets are not tracked. Fish loads them from `~/.config/fish/secrets.fish`
(create it locally, `chmod 600`).

# Setting up a Darwin Environment

## 0. Clone the Repository

```bash
git clone git@github.com:yeonhwan/dotfiles.git ~/dotfiles
# if SSH keys are not set up yet
git clone https://github.com/yeonhwan/dotfiles.git ~/dotfiles
```

## 1. Install Nix

Follow the official installer at <https://nixos.org/download/>, or:

```bash
sh <(curl -L https://nixos.org/nix/install)
```

This installs Nix in multi-user (daemon) mode, which is what this configuration expects.

## 2. Bootstrap nix-darwin

`nix-command` and `flakes` must be enabled before the first build. On a fresh machine there is
no `/etc/nix/nix.conf` yet, so pass the features as flags for this one command:

```bash
sudo nix --extra-experimental-features "nix-command flakes" \
  run nix-darwin -- switch --flake ~/dotfiles/nix/.config/nix#default
```

Notes:

- `sudo` is required. nix-darwin runs the entire activation as root as of 25.05.
- Do **not** put `experimental-features` in `~/.config/nix/nix.conf`. Under `sudo`, Nix falls back
  to root's home (`/var/root`) and never reads it — this produces a confusing
  `nix-command is disabled` error. After the first successful build, `nix.settings.experimental-features`
  in the flake takes over.
- Do **not** use `--impure`. `username` and `system` are hardcoded in `flake.nix`.

### If activation aborts on `/etc`

```
error: Unexpected files in /etc, aborting activation
```

nix-darwin refuses to overwrite files it did not create. Back them up and retry:

```bash
sudo mv /etc/nix/nix.conf /etc/nix/nix.conf.before-nix-darwin
sudo mv /etc/bashrc      /etc/bashrc.before-nix-darwin
sudo mv /etc/zshrc       /etc/zshrc.before-nix-darwin
```

On a managed/corporate machine, diff these first — proxy settings, internal CA certs, or PATH
entries injected by IT will be replaced by the nix-darwin symlinks.

## 3. Stow Dotfiles

Each top-level directory in `~/dotfiles` is a stow package whose internal structure is mirrored
into `$HOME`.

```bash
cd ~/dotfiles
stow -n -v */   # dry run — always check this first
stow */         # apply all packages
stow nvim nix   # or apply specific ones
```

Do **not** run `stow .`. That treats the repo root as a single package and symlinks the package
directories themselves into `$HOME` (`~/nvim`, `~/nix`, …). The trailing slash in `*/` matches
directories only, keeping `README.md` and friends out of it.

## Verifications

```bash
nix --version
darwin-rebuild --version
ls -la ~/.zshrc          # should point into /nix/store — proves home-manager ran
ls -la /nix/var/nix/profiles/system*   # generation count
```

If `~/.zshrc` is missing, home-manager did not run. It is the **last** stage of activation, so any
earlier failure — most commonly Homebrew or `mas` — silently skips it. Check the tail of the build
log for `Activating home-manager configuration for <user>`.

## Daily Use

```bash
# rebuild after config changes
sudo darwin-rebuild switch --flake ~/dotfiles/nix/.config/nix#default
# or the shell alias
buildflake

# update inputs, then rebuild (brew packages update during activation)
nix flake update

# garbage collect
sudo nix-collect-garbage -d && nix-collect-garbage -d

# rollback: checkout an older commit and rebuild
```

Always build against the real path (`~/dotfiles/nix/.config/nix`), not the stowed symlink at
`~/.config/nix`. Pick one and stay consistent.

Update inputs quarterly. Going six months between updates means absorbing several breaking
changes at once, which makes failures much harder to isolate.

## Notes and Troubleshooting

**Homebrew is not installed**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Brew package error mentioning `Application.app`**

Delete the app from `/Applications` and let brew reinstall it. `mas` (App Store) failures are
also common on managed machines — a failure here aborts activation before home-manager.

**SSH key issues with Git**

```bash
ssh -T git@github.com
```

**Xcode CLI tools missing**

```bash
xcode-select --install
```

**`$HOME is not owned by you` warning**

Harmless. Under `sudo`, Nix ignores `$HOME` and uses the passwd entry instead. It only matters
because it explains why per-user `nix.conf` is not read — see step 2.

**`Git tree is dirty` warning**

Harmless. Uncommitted changes mean `system.configurationRevision` records `dirtyRev`.

# Per-machine values.
#
# This file is a stub. Fill it in by running:
#
#   ./scripts/bootstrap.sh
#
# The script detects username / hostname / arch, writes them here, and marks
# the file skip-worktree so your local values never show up as git changes.
#
# Do not commit real values. If you need to reset:
#
#   git update-index --no-skip-worktree nix/.config/nix/profile.nix
#   git checkout -- nix/.config/nix/profile.nix
{
  username  = "changeme";
  hostname  = "changeme";
  useremail = "yeonhwandev@gmail.com";
  system    = "aarch64-darwin";
}

{ lib, pkgs, ... }:
# Server profile (Docker prod VMs): an explicit allowlist, never import-tree, so a module
# added for a workstation never reaches the servers on its own.
{
  imports = [
    ../home/default.nix
    ../home/hm-switch.nix
    ../home/home-manager.nix
    ../home/shell/zsh.nix
    ../home/env/fnox.nix
    ../home/env/mise.nix
    ../home/theme/stylix.nix
    ../home/dev/git.nix
    ../home/cli/bat.nix
    ../home/cli/btop.nix
    ../home/cli/duf.nix
    ../home/cli/dust.nix
    ../home/cli/eza.nix
    ../home/cli/fd.nix
    ../home/cli/fzf.nix
    ../home/cli/jq.nix
    ../home/cli/lazydocker.nix
    ../home/cli/ripgrep.nix
    ../home/cli/starship.nix
    ../home/cli/tmux.nix
    ../home/cli/vivid.nix
    ../home/cli/yq.nix
    ../home/cli/zoxide.nix
  ];

  dotfiles.profile = "server";

  xdg.configFile."mise/config.toml".source = lib.mkForce ../config/mise/server.toml;
  xdg.configFile."fnox/config.toml".source = lib.mkForce ../config/fnox/server.toml;

  # A detached session must survive the SSH disconnect.
  programs.tmux.extraConfig = lib.mkAfter "set -g destroy-unattached off";

  home.sessionVariables.EDITOR = "vim";

  # The options manpage evaluates every Home Manager option: most of the eval RAM on a small VM.
  manual.manpages.enable = false;

  # Every glibc locale (~220 MiB) has no use on a server.
  i18n.glibcLocales = pkgs.glibcLocales.override {
    allLocales = false;
    locales = [
      "en_US.UTF-8/UTF-8"
      "fr_FR.UTF-8/UTF-8"
    ];
  };
}

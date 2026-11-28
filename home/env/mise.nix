{ lib, ... }:
{
  programs.mise.enable = true;
  programs.mise.enableZshIntegration = false;

  xdg.configFile."mise/config.toml".source = ../../config/mise/global.toml;

  # Must run after fnox: mise.toml can reference fnox-exported env vars.
  dotfiles.zshInit.mise = lib.hm.dag.entryAfter [ "fnox" ] ''
    eval "$(mise activate zsh)"
  '';
}

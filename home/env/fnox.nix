{ lib, ... }:
{
  xdg.configFile."fnox/config.toml".source = ../../config/fnox/global.toml;
  home.file."git/gitlab/fnox.toml".source = ../../config/fnox/gitlab.toml;
  home.file."git/work/fnox.toml".source = ../../config/fnox/work.toml;
  home.file."git/nas/fnox.toml".source = ../../config/fnox/nas.toml;

  # Must run after bws: fnox reads BWS-exported env vars.
  # fnox and its bws provider are mise tools: run them through mise, and load the secrets once
  # here so mise hooks already see them when mise activates.
  dotfiles.zshInit.fnox = lib.hm.dag.entryAfter [ "bws" ] ''
    if mise which fnox >/dev/null 2>&1; then
      eval "$(MISE_EXEC_AUTO_INSTALL=0 mise exec -- fnox activate zsh)"
      eval "$(MISE_EXEC_AUTO_INSTALL=0 mise exec -- fnox hook-env -s zsh)"
    fi
  '';
}

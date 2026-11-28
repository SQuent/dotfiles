{ pkgs, lib, ... }:
# kubectl itself comes from mise.
let
  kubeAliases = pkgs.fetchFromGitHub {
    owner = "dbz";
    repo = "kube-aliases";
    rev = "bfba5b625d613522947b1f526728cfba9430af63";
    hash = "sha256-+PCDWYgl/s+KbQ2pxbhlUv+WQB6njrJYFHhtxxzQgPM=";
  };
in
{
  home.packages = with pkgs; [
    kubectx
    kdash
    ctop
    helm-docs
  ];

  programs.k9s.enable = true;

  programs.zsh.shellAliases.k = "kubectl";

  # Sourced after mise, not as a programs.zsh plugin: it runs `kubectl completion` on load.
  dotfiles.zshInit.kubeAliases = lib.hm.dag.entryAfter [ "mise" ] ''

    source ${kubeAliases}/kube-aliases.plugin.zsh
  '';
}

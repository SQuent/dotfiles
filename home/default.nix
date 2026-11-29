{
  lib,
  config,
  pkgs,
  ...
}:

let
  # Impure by design: resolved at activation time so this
  # flake works unmodified for any user/machine.
  envOr =
    name: fallback:
    let
      value = builtins.getEnv name;
    in
    if value != "" then value else fallback;

  username = envOr "USER" (
    envOr "LOGNAME" (throw "dotfiles: neither $USER nor $LOGNAME is set (home-manager needs --impure)")
  );

  homeDirectory = envOr "HOME" (throw "dotfiles: $HOME is not set (home-manager needs --impure)");
in
{
  options.dotfiles.path = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/dotfiles";
    description = ''
      Absolute path to this checkout on the target machine. Single source of
      truth for every module that needs to point back at the repo
      (hm-switch, the hm* aliases, theme-pick/wallpaper-pick).
    '';
  };

  options.dotfiles.profile = lib.mkOption {
    type = lib.types.enum [
      "full"
      "server"
    ];
    default = "full";
    description = ''
      Profile this generation is built from: full (every module under home/) or
      server (the allowlist in profiles/server.nix).
    '';
  };

  options.dotfiles.flakeConfig = lib.mkOption {
    type = lib.types.str;
    readOnly = true;
    default =
      let
        inherit (pkgs.stdenv.hostPlatform) system;
      in
      if config.dotfiles.profile == "full" then system else "${system}-${config.dotfiles.profile}";
    description = ''
      This generation's homeConfigurations entry, rebuilt by hm-switch and the hm* aliases.
    '';
  };

  config = {
    home.username = username;
    home.homeDirectory = homeDirectory;

    home.stateVersion = "26.05";

    home.sessionPath = [ "${config.home.homeDirectory}/.local/bin" ];

    programs.home-manager.enable = true;
  };
}

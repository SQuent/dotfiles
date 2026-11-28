{ ... }:
# One identity per git/<context>/ tree: fnox.toml (secrets) + mise.toml (env, hooks).
{
  home.file = {
    "git/gitlab/fnox.toml".source = ../../config/fnox/gitlab.toml;
    "git/work/fnox.toml".source = ../../config/fnox/work.toml;
    "git/nas/fnox.toml".source = ../../config/fnox/nas.toml;

    "git/gitlab/mise.toml".source = ../../config/mise/gitlab.toml;
    "git/work/mise.toml".source = ../../config/mise/work.toml;
    "git/nas/mise.toml".source = ../../config/mise/nas.toml;
  };
}

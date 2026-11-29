{ pkgs, ... }:
# Git identity (name/email per github/gitlab/work/nas context) is set
# dynamically via fnox-exported env vars.
{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      rebase = {
        autoStash = true;
        updateRefs = true;
      };
      push.autoSetupRemote = true;
      fetch.prune = true;
      rerere.enabled = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      # Config-based hook (git >= 2.54): runs alongside each repo's own .git/hooks/pre-commit.
      hook.gitleaks = {
        event = "pre-commit";
        command = "${pkgs.gitleaks}/bin/gitleaks git --pre-commit --staged --redact --no-banner --verbose --log-level warn";
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options.navigate = true;
  };

  programs.zsh.shellAliases = {
    g = "git";
    gs = "git status";
    ga = "git add";
    gaa = "git add .";
    grm = "git rm";
    gc = "git commit";
    gps = "git push";
    gpl = "git pull";
    gf = "git fetch";
    grb = "git rebase";
    grba = "git rebase --abort";
    grbc = "git rebase --continue";
    gm = "git merge";
    gi = "git init";
    gcl = "git clone";
    gch = "git checkout";
    gb = "git branch";
    gd = "git diff";
    gtree = "git log --graph --oneline --decorate --abbrev-commit";
    gl = "git log";
    wip = ''git add .; git commit -m "wip"; git push'';
    pc = "pre-commit run --all-files";
  };
}

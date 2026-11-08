{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    git-absorb
  ];

  programs.git = {
    enable = true;
    ignores = [
      ".direnv"
      ".envrc"
      ".helix"
    ];
    settings = {
      core.editor = "${pkgs.helix}/bin/hx";
      commit.verbose = true;
      diff.wsErrorHighlight = "all";
      diff.submodule = "log";
      interactive.singleKey = true;
      push.autoSetupRemote = true;
      status.submoduleSummary = -1;
      submodule.fetchJobs = 0;
      rebase.missingCommitsCheck = "warn";
      alias = {
        a = "add";
        ap = "add -p";
        c = "commit";
        cf = "commit --fixup";
        sw = "switch";
        st = "status -sb";
        ls = "log --oneline";
        ll = "log --stat";
        lt = "log --graph --oneline";
        llt = "log --graph --stat";
        l = "log -1 HEAD --stat";
        r = "reset";
        rh = "reset --hard";
        rhh = "reset --hard HEAD";
        rp = "rev-parse HEAD";
        reb = "rebase";
        rebc = "rebase --continue";
        reba = "rebase --abort";
        rebi = "rebase -i --autostash --autosquash";
        cp = "cherry-pick";
        cpc = "cherry-pick --continue";
        cpa = "cherry-pick --abort";
        puf = "push --force-with-lease";
      };
    };
  };

  programs.diff-so-fancy = {
    enable = true;
    enableGitIntegration = true;
    settings = {
      markEmptyLines = false;
      stripLeadingSymbols = false;
    };
  };

  programs.lazygit = {
    enable = true;
  };
}

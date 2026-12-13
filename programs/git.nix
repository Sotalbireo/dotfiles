{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      commit.gpgsign = true;
      core.autocrlf = false;
      core.pager = "delta";
      delta.plus-color = "#012800";
      delta.minus-color = "#320001";
      delta.line-numbers = true;
      delta.side-by-side = true;
      delta.navigate = true;
      delta.hyperlinks = true;
      delta.hyperlinks-file-link-format = "vscode://file/{path}:{line}";
      gpg.format = "ssh";
      init.defaultBranch = "master";
      interactive.diffFilter = "delta --color-only";
      merge.conflictstyle = "zdiff3";
      pull.autostash = true;
      rebase.autoStash = true;
      tag.gpgSign = true;
    };
  };
}

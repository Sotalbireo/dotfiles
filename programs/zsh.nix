{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    completionInit = "autoload -Uz compinit promptinit && compinit && promptinit";
    envExtra = pkgs.lib.escapeShellArg "SSH_AUTH_SOCK=~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
    history = {
      findNoDups = true;
      extended = true;
      ignoreAllDups = true;
      ignoreDups = true;
      ignorePatterns = [
        ".."
        "cd *"
        "gl"
        "l[als]"
        "l[als] *"
        "man *"
        "tl"
        "tldr *"
      ];
      ignoreSpace = true;
      save = 100000;
      size = 1000;
    };
    setOptions = [
      "AUTO_LIST"
      "AUTO_MENU"
      "AUTO_RESUME"
      "BANG_HIST" # (aka. HIST_EXPAND)
      "HIST_REDUCE_BLANKS"
      "HIST_NO_STORE"
      "PUSHD_IGNORE_DUPS"
    ];
    shellAliases = {
      ".." = "cd ../";
      c = "calc ''$1";
      ccusage = "pnpm dlx ccusage@latest";
      ghl = "cd $(ghq root)/$(ghq list | peco)";
      # ghh = "hub browse $(ghq list | peco | cut -d \"/\" -f 2,3)"; # GitHubブラウザで開くやつ
      ll = "ls -alh";
      pnpx = "pnpm dlx";
    };
    siteFunctions = {
    };
  };
}

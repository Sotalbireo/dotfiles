{ userName, ... }:
{
  ### nix-darwin packages
  programs = {
    _1password.enable = true;
    _1password-gui.enable = true;

    mas = {
      cleanup = false;
      enable = true;
    };
  };

  programs.mas.packages = {
    "1Password for Safari" = 1569813296;
    "AdGuard: Ad Blocker for Safari" = 1440147259;
    Ionica = 1470230251;
    LocalSend = 1661733229;
    "MenuBar Stats" = 714196447;
    "The Unarchiver" = 425424353;
    "Windows App" = 1295203466;
    Xcode = 497799835;
  };

  ### home-manager packages
  # 動的キー ${userName} は同一属性セット内で2回定義できないため、1ブロックにまとめる
  home-manager.users.${userName} = {
    programs = {
      vscode.enable = true;
      vscodium.enable = true;
      zed-editor.enable = true;
    };

    programs.zed-editor = {
      extensions = [
        "mcp-server-context7"
        "dockerfile"
        "html"
        "nix"
        "oxc"
        "sql"
        "taskfile"
        "toml"
        "vue"
      ];
      userSettings = {
        "$schema" = "zed://schemas/settings";
        agent = {
          auto_compact = {
            enabled = false;
            threshold = "90%";
          };
          dock = "right";
          favorite_models = [ ];
          model_parameters = [ ];
          notify_when_agent_waiting = "all_screens";
          play_sound_when_agent_done = "always";
          tool_permissions = {
            tools = {
              create_directory.default = "allow";
            };
          };
          use_modifier_to_send = true;
        };
        agent_servers = {
          claude-acp = {
            default_config_options = {
              effort = "medium";
              mode = "auto";
              model = "sonnet";
            };
            type = "registry";
          };
          codex-acp = {
            default_config_options = {
              collaboration_mode = "default";
              fast-mode = false;
              mode = "workspace-write";
              model = "gpt-6-sol";
              reasoning_effort = "medium";
            };
            favorite_config_option_values = {
              mode = [ "workspace-write" ];
            };
            type = "registry";
          };
          github-copilot-cli.type = "registry";
        };
        base_keymap = "VSCode";
        buffer_font_family = "MomiageMono Nerd Font";
        buffer_font_features.calt = false;
        buffer_font_size = 14.0;
        cli_default_open_behavior = "existing_window";
        collaboration_panel.dock = "left";
        context_servers = {
          mcp-server-context7 = {
            enabled = true;
            remote = false;
            settings = {
              context7_api_key = "";
            };
          };
        };
        debugger.dock = "left";
        diff_view_style = "split";
        edit_predictions.provider = "zed";
        ensure_final_newline_on_save = true;
        git = {
          inline_blame = {
            padding = 6;
          };
        };
        git_panel.dock = "left";
        icon_theme = "Zed (Default)";
        languages = {
          Taskfile = {
            hard_tabs = false;
            language_servers = [ "yaml-language-server" ];
            line_ending = "enforce_lf";
            preffered_line_length = 120;
            tab_size = 2;
          };
        };
        lsp = {
          yaml-language-server = {
            settings = {
              yaml = {
                keyOrdering = false;
                schemas = {
                  "https://taskfile.dev/schema.json" = "**/Taskfile.yml";
                };
              };
            };
          };
        };
        mouse_wheel_zoom = true;
        outline_panel.dock = "left";
        project_panel.dock = "left";
        proxy = "";
        session.trust_all_worktrees = true;
        telemetry = {
          diagnostics = false;
          metrics = false;
        };
        terminal = {
          bell = "system";
          dock = "left";
          shell = "system";
          toolbar.breadcrumbs = true;
        };
        theme = {
          dark = "One Dark";
          light = "One Light";
          mode = "system";
        };
        ui_font_size = 14;
      };
    };
  };
}

{ config, pkgs, ... }:
let
  # Rendered by Noctalia from the community VSCode template; see the user template below.
  themeFile = "${config.xdg.dataHome}/noctalia/vscode/noctalia-color-theme.json";

  # A theme extension whose color theme is a link to the file Noctalia renders.
  noctaliaTheme =
    let
      publisher = "noctalia";
      name = "noctalia-theme";
      uniqueId = "${publisher}.${name}";
      version = "0.0.0";
      packageJson = builtins.toJSON {
        inherit name publisher version;
        displayName = "Noctalia";
        engines.vscode = "^1.0.0";
        contributes.themes = [
          {
            label = "Noctalia";
            uiTheme = "vs-dark";
            path = "./themes/noctalia-color-theme.json";
          }
        ];
      };
    in
    pkgs.runCommand "vscode-extension-${uniqueId}-${version}"
      {
        inherit version;
        vscodeExtPublisher = publisher;
        vscodeExtName = name;
        vscodeExtUniqueId = uniqueId;
      }
      ''
        dir=$out/share/vscode/extensions/${uniqueId}
        mkdir -p $dir/themes
        echo '${packageJson}' > $dir/package.json
        ln -s ${themeFile} $dir/themes/noctalia-color-theme.json
      '';

  dance = pkgs.vscode-utils.extensionFromVscodeMarketplace {
    publisher = "gregoire";
    name = "dance";
    version = "0.5.16000";
    hash = "sha256-LOUsRQ18G4xARYO7RLz/YHvMv+Jg7ICWDG40iDjWWww=";
  };

  danceHelix = pkgs.vscode-utils.extensionFromVscodeMarketplace {
    publisher = "gregoire";
    name = "dance-helix";
    version = "0.1.1001";
    hash = "sha256-wWOlBsOJEQ8rjN3yMsegYg/8t3Jy6Gz/RyCn4/Ts7ZE=";
  };
in
{
  programs.noctalia.settings.theme.templates.user.vscode = {
    input_path = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/noctalia-dev/community-templates/e56851fce188ae8421442e682607829249bcb564/vscode/vscode.json";
      hash = "sha256-+ttwrR5teOo4vIth6oumaC/zbCI8xWCYN7uilzAebC8=";
    };
    output_path = themeFile;
  };

  programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhs;

    profiles.default = {
      extensions = [
        noctaliaTheme
        pkgs.vscode-extensions.jnoortheen.nix-ide
        dance
        danceHelix
      ];
      keybindings = [
        {
          "key" = "alt+l";
          "command" = "workbench.action.nextEditor";
        }
        {
          "key" = "alt+h";
          "command" = "workbench.action.previousEditor";
        }
      ];
      userSettings = {
        "editor.codeLens" = false;

        # Resolved by fontconfig to the system monospace font.
        "editor.fontFamily" = "monospace";
        "scm.inputFontFamily" = "editor";
        "chat.editor.fontFamily" = "monospace";

        "telemetry.telemetryLevel" = "off";
        "update.mode" = "none";
        "extensions.autoUpdate" = false;
        "extensions.autoCheckUpdates" = false;

        "diffEditor.ignoreTrimWhitespace" = false;
        "editor.autoClosingOvertype" = "never";
        "editor.autoClosingDelete" = "never";
        "editor.acceptSuggestionOnCommitCharacter" = false;
        "editor.acceptSuggestionOnEnter" = "off";
        "editor.autoSurround" = "never";
        "editor.dragAndDrop" = false;
        "editor.minimap.enabled" = false;
        "editor.folding" = false;
        "editor.foldingHighlight" = false;
        "extensions.ignoreRecommendations" = true;
        "files.autoSave" = "onWindowChange";
        "workbench.colorTheme" = "Noctalia";
      };
    };
  };
}

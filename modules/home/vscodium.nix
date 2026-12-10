{
  programs.vscodium = {
    enable = true;
    pkg = pkgs.vscodium-fhs;

    profiles.default = {
      keybindings = [
        {
          "key" = "alt+k";
          "command" = "workbench.action.nextEditorInGroup";
        }
        {
          "key" = "alt+j";
          "command" = "workbench.action.previousEditorInGroup";
        }
      ];
      userSettings = {
        "editor.codeLens" = false;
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
      };
    };
  };
}

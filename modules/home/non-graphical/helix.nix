{
  pkgs,
  ...
}:
{
  programs.helix = {
    enable = true;
    defaultEditor = true;
    package = pkgs.steelix;

    settings = {
      theme = "noctalia";
      editor = {
        true-color = true;
        color-modes = true;
        line-number = "relative";
        cursor-shape.insert = "underline";
        inline-diagnostics.cursor-line = "hint";
        end-of-line-diagnostics = "warning";
        inline-diagnostics.other-lines = "error";
        clipboard-provider = "wayland";
      };
      keys.normal = {
        space.L = [
          ":new"
          ":insert-output lazygit"
          ":buffer-close!"
          ":redraw"
        ];
        space.l = [
          ":sh rm -f /tmp/unique-file"
          ":insert-output yazi %{buffer_name} --chooser-file=/tmp/unique-file"
          '':insert-output echo "\x1b[?1049h\x1b[?2004h" > /dev/tty''
          ":open %sh{cat /tmp/unique-file}"
          ":redraw"
        ];
      };
    };
    languages = {
      language-server = {
        ltex-ls = {
          command = "${pkgs.ltex-ls-plus}/bin/ltex-ls-plus";
        };
      };
      language = [
        {
          name = "git-commit";
          "language-servers" = [
            "ltex-ls"
          ];
        }
        {
          name = "markdown";
          language-servers = [
            "ltex-ls"
          ];
          file-types = [
            "md"
            "txt"
          ];
          scope = "text.markdown";
        }
      ];
    };
  };
}

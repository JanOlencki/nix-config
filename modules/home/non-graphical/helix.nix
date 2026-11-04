{
  pkgs,
  pkgs-unstable,
  lib,
  inputs,
  ...
}:
let
  steelixWithNewRuntime = pkgs.steelix.override (orig: {
    helix = pkgs.helix.override (origHelix: {
      helix-unwrapped = pkgs.helix-unwrapped.overrideAttrs (origUnwrapped: {
        src = pkgs.fetchFromGitHub {
          owner = "mattwparas";
          repo = "helix";
          rev = "47b4664ac868b334c9cb914d6b6bfa2045249d13";
          hash = "sha256-+090DLPNNsDoYpAEgH9r5+8n0jQSbL7/5ThUJIT2yGg=";
        };

      });
      lockedGrammars = lib.importJSON "${inputs.nixpkgs}/pkgs/by-name/he/helix/grammars.json" // {
        systemverilog = {

        };
      };

      grammarsOverlay = (
        final: prev: {
          tree-sitter-beancount = prev.tree-sitter-beancount.override {
            excludeBrokenTreeSitterJson = false;
          };
          tree-sitter-git-rebase = prev.tree-sitter-git-rebase.overrideAttrs {
            dontPatch = true;
          };
          tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
            excludeBrokenTreeSitterJson = false;
          };
          tree-sitter-janet-simple = prev.tree-sitter-janet-simple.override {
            excludeBrokenTreeSitterJson = false;
          };
          tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
            dontCheckForBrokenSymlinks = true;
          };
          tree-sitter-sql = prev.tree-sitter-sql.override {
            generate = false;
          };
          tree-sitter-systemverilog = pkgs-unstable.tree-sitter-grammars.tree-sitter-systemverilog;
        }
      );
    });
  });
in
{
  _module.args.pkgs-unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };

  programs.helix = {
    enable = true;
    package = steelixWithNewRuntime;
    defaultEditor = true;

    settings = {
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
          command = "${pkgs.ltex-ls}/bin/ltex-ls";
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

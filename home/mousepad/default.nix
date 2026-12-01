{ pkgs, lib, ... }:

# Mousepad: a plain GUI text editor (GTK3, Xfce, same family as Thunar).
# The window picks up the catppuccin-gtk theme; the text area uses the
# Catppuccin Mocha GtkSourceView scheme. Mousepad is the default app for
# text MIME types, so Thunar (and xdg-open) opens text files in it.
let
  # text files Thunar (xdg-open) should open in Mousepad
  textMimeTypes = [
    "text/plain"
    "text/markdown"
    "text/x-markdown"
    "text/x-log"
    "text/csv"
    "text/x-csrc"
    "text/x-chdr"
    "text/x-c++src"
    "text/x-c++hdr"
    "text/x-java"
    "text/x-python"
    "text/x-script.python"
    "text/x-shellscript"
    "text/x-lua"
    "text/x-go"
    "text/rust"
    "text/x-nix"
    "text/x-csharp"
    "text/x-scala"
    "text/css"
    "text/javascript"
    "text/x-makefile"
    "text/x-cmake"
    "text/x-tex"
    "application/json"
    "application/x-yaml"
    "application/toml"
    "application/xml"
    "application/x-shellscript"
    "application/javascript"
    "application/typescript"
  ];
  catppuccin-gtksourceview = pkgs.fetchFromGitHub {
    owner = "catppuccin";
    repo = "gedit";
    rev = "c118958d28298d80c869f06d4b8a794df9e0c2c5";
    hash = "sha256-ypKQfA912nZDCQK+NdhUyy/td3l1p816hx5QDxVtugE=";
  };
in
{
  home.packages = [ pkgs.mousepad ];

  xdg.mimeApps.defaultApplications = lib.genAttrs textMimeTypes (_: "org.xfce.mousepad.desktop");

  # Mousepad 0.7 uses GtkSourceView 4
  xdg.dataFile."gtksourceview-4/styles/catppuccin-mocha.xml".source =
    "${catppuccin-gtksourceview}/themes/catppuccin-mocha.xml";

  dconf.settings = {
    "org/xfce/mousepad/preferences/view" = {
      color-scheme = "catppuccin-mocha";
      show-line-numbers = true;
      highlight-current-line = true;
      match-braces = true;
      tab-width = lib.hm.gvariant.mkUint32 2; # schema type "u"
      insert-spaces = true;
      font-name = "JetBrainsMono Nerd Font 11";
      use-default-monospace-font = false;
    };
    "org/xfce/mousepad/preferences/window" = {
      statusbar-visible = true;
    };
  };
}

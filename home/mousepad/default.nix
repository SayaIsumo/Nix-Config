{ pkgs, lib, ... }:

# Mousepad: a plain GUI text editor (GTK3, Xfce, same family as Thunar).
# The window picks up the catppuccin-gtk theme; the text area uses the
# Catppuccin Mocha GtkSourceView scheme. nvim stays the default for text
# MIME types (home/neovim); Mousepad is under "Open With" in Thunar.
let
  catppuccin-gtksourceview = pkgs.fetchFromGitHub {
    owner = "catppuccin";
    repo = "gedit";
    rev = "c118958d28298d80c869f06d4b8a794df9e0c2c5";
    hash = "sha256-ypKQfA912nZDCQK+NdhUyy/td3l1p816hx5QDxVtugE=";
  };
in
{
  home.packages = [ pkgs.mousepad ];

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

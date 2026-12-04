{ pkgs, ... }:

# catppuccin/nix has no lf module, so the file colors come from a whiskers
# template rendered at build time (edit colors.tera, not the output).
let
  colors =
    pkgs.runCommand "lf-catppuccin-colors"
      {
        nativeBuildInputs = [ pkgs.catppuccin-whiskers ];
      }
      ''
        whiskers ${./colors.tera} --flavor mocha > $out
      '';
in
{
  programs.lf.enable = true;

  xdg.configFile."lf/colors".source = colors;
}

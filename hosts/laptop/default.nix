# Intel Tiger Lake laptop (Iris Xe)
{ ... }:

{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "laptop";

  # power: switchable profiles (waybar click / powerprofilesctl), battery info
  # for waybar + critical-battery action, Intel thermal management
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.thermald.enable = true;

  # waybar battery/backlight/power-profile modules, idle dim + suspend,
  # low-battery notifications (home/hyprland/laptop.nix)
  home-manager.users.saya.laptop.enable = true;

  # GPG commit-signing key on this machine
  home-manager.users.saya.programs.git.signing.key = "2FF5CF72BDB0AFEF33A4FDEE5FB0358D1CA8E812";
}

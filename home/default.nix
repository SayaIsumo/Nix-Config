{ pkgs, ... }:

{

  imports = [
    ./neovim
    ./starship
    ./tmux
    ./kitty
    ./zsh
    ./git
    ./gpg
    ./claude-desktop
    ./hyprland
    ./fastfetch
    ./zen-browser
    ./mousepad
    ./lf
  ];

  home.username = "saya";
  home.homeDirectory = "/home/saya";
  home.packages = with pkgs; [
    claude-code
    curl
    wget
    sshfs
    nil
    nixfmt
    ripgrep
    whatsie
    protonplus
    # 5.1 hands mpv the video-only HLS variant, so hianime streams with
    # separate audio renditions play silent. Fixed upstream in #1967, not
    # yet released; drop this override once nixpkgs ships > 5.1.
    (ani-cli.overrideAttrs (old: {
      version = "5.1-unstable-2026-10-22";
      src = fetchFromGitHub {
        owner = "pystardust";
        repo = "ani-cli";
        rev = "0301d67d5768d332b049821a30082ad43d9a215a";
        hash = "sha256-NfC6dUwleAu0VX314EetbsxmjOFjWF9823zbwOcyw5s=";
      };
    }))
    libreoffice
    zip
    rar
    unzip
    p7zip
    helvum
    gimp
    rawtherapee
    wowup-cf
    faugus-launcher
    # nixpkgs is stuck on 3.0.0; 3.1.2 update is in NixOS/nixpkgs#581857.
    # Drop this override once nixpkgs ships >= 3.1.2. 3.1 moved to Qt6 and
    # newer protobuf, so the inputs are swapped too (same as the PR).
    ((cockatrice.override {
      qt5 = qt6;
      protobuf_21 = protobuf;
    }).overrideAttrs (old: rec {
      version = "2026-10-25-Release-3.1.2";
      src = fetchFromGitHub {
        owner = "Cockatrice";
        repo = "Cockatrice";
        rev = version;
        hash = "sha256-yyvdg1PFdNnSGqXW37AebjA6sH3XadCBQI6AvdFwCPQ=";
      };
    }))
  ];

  home.file = {
    ".config/nixpkgs/config.nix".text = ''
      {
          allowUnfree = true;
      }
    '';
  };

  programs.bash.enable = true;

  # Declarative default apps. Vesktop (Electron) claimed http/https/text/html
  # in the mutable mimeapps.list, so Steam and every other xdg-open link
  # opened in Discord. force overwrites the old hand-edited file.
  xdg.mimeApps =
    let
      browser = "zen-beta.desktop";
    in
    {
      enable = true;
      defaultApplications = {
        "text/html" = browser;
        "application/xhtml+xml" = browser;
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "x-scheme-handler/about" = browser;
        "x-scheme-handler/unknown" = browser;
        "x-scheme-handler/discord" = "vesktop.desktop";
        "x-scheme-handler/claude" = "claude.desktop";
        "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
        "x-scheme-handler/mailto" = "userapp-Evolution-EH53X3.desktop";
        "application/vnd.microsoft.portable-executable" = "protontricks-launch.desktop";
      };
    };
  xdg.configFile."mimeapps.list".force = true;

  # Apps listed here are themed through catppuccin/nix; the rest is set up by
  # hand (lf via the whiskers template in home/lf).
  catppuccin = {
    enable = true;
    autoEnable = false;
    flavor = "mocha";
    accent = "lavender";
    vesktop.enable = true;
    btop.enable = true;
    bat.enable = true;
    lazygit.enable = true;
    mpv.enable = true;
    mangohud.enable = true;
    wlogout.enable = true;
    zathura.enable = true;
    dunst.enable = true;
  };

  # Installed through their programs.* modules so catppuccin can write their config
  programs.btop.enable = true;
  programs.bat.enable = true;
  programs.lazygit.enable = true;
  programs.mpv.enable = true;
  programs.mangohud.enable = true;

  # mutableSettings merges the theme into settings.json, which stays writable
  # for Vencord. Close Vesktop before rebuilding when this changes.
  programs.vesktop = {
    enable = true;
    vencord.mutableSettings = true;
  };

  # Zen's launcher links KeePassXC's native messaging manifest into
  # ~/.mozilla/native-messaging-hosts (see home/zen-browser), so the
  # KeePassXC-Browser extension keeps finding keepassxc-proxy after every
  # update. Untick "Update native messaging manifest files at startup" in
  # KeePassXC's Browser Integration > Advanced, or it will complain that
  # it can't overwrite the read-only link.
  programs.keepassxc.enable = true;

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  home.stateVersion = "26.05";
}

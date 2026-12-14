{
  description = "Saya's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    claude-desktop = {
      url = "github:k3d3/claude-desktop-linux-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      claude-desktop,
      catppuccin,
      zen-browser,
      ...
    }:
    {
      nixosConfigurations =
        let
          # shared configuration.nix + home, plus hosts/<host>/ for per-machine bits
          mkHost =
            host:
            nixpkgs.lib.nixosSystem {
              system = "x86_64-linux";
              modules = [
                ./configuration.nix
                ./hosts/${host}
                {
                  environment.etc."nix/inputs/nixpkgs".source = nixpkgs.outPath;
                  nix.settings.nix-path = [ "nixpkgs=/etc/nix/inputs/nixpkgs" ];
                  nix.registry.nixpkgs.flake = nixpkgs;
                }
                home-manager.nixosModules.home-manager
                {
                  home-manager.useGlobalPkgs = true;
                  home-manager.useUserPackages = true;
                  # Rename files HM would clobber (e.g. btop.conf written by the app itself)
                  # to <name>.hm-bak instead of failing activation and leaving ~ stale.
                  home-manager.backupFileExtension = "hm-bak";
                  home-manager.extraSpecialArgs = { inherit claude-desktop; };
                  home-manager.sharedModules = [
                    catppuccin.homeModules.catppuccin
                    zen-browser.homeModules.beta
                  ];
                  home-manager.users.saya = import ./home;
                }
              ];
            };
        in
        {
          desktop = mkHost "desktop";
          laptop = mkHost "laptop";
        };
    };
}

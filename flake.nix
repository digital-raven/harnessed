{
  description = "Harness Hyprland";

  inputs = {
    nixpkgs.url = "github:digital-raven/nixpkgs/nixos-25.05";

    home-manager.url = "github:digital-raven/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    stylix.url = "github:digital-raven/stylix/release-25.05";
    stylix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    home-manager,
    stylix,
    ...
  }: let
    systems = [
      "x86_64-linux"
    ];

    forAllSystems = nixpkgs.lib.genAttrs systems;
    localFlake = {inherit inputs self;};
  in {
    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra);

    nixosModules = {
      hyprland = ./hyprland;
    };

    homeModules = {
      hyprland = {
        monitors = ./hyprland/home-manager/monitors.nix;
      };
      themes = nixpkgs.lib.modules.importApply ./themes {
        inherit localFlake;
      };
    };
  };
}

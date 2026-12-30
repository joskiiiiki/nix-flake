{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix.url = "github:danth/stylix";

    dms = {
      url = "github:duxlabs-dev/dux-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mandara = {
      url = "github:theHamdiz/mandara";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs"; # this line is optional, prevents downloading two versions of nixpkgs but disables cache
    };
    palettify = {
      url = "github:joskiiiiki/palettify-rust";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      system = "x86_64-linux";
      utils = import ./utils.nix { inherit nixpkgs inputs; };
      lib = nixpkgs.lib.extend (_: _: import ./lib/colors.nix { lib = nixpkgs.lib; });
      overlays = [
        (final: prev: {
          palettify = inputs.palettify.packages.${system}.default;
          # khal's sphinx docs don't produce man pages; the empty "man" output fails the build
          khal = prev.khal.overrideAttrs (old: {
            outputs = builtins.filter (o: o != "man") old.outputs;
          });
        })
      ];
      modules = with inputs; [
        home-manager.nixosModules.home-manager
        stylix.nixosModules.stylix
        mandara.nixosModules.default
      ];
    in
    {
      nixosConfigurations = {
        niX1os = utils.mkDesktopSystem {
          inherit system overlays;
          modules = modules ++ [
            inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x1-yoga
          ];
          config = ./hosts/niX1os/configuration.nix;
        };
        nixos = utils.mkDesktopSystem {
          inherit system overlays;
          modules = modules ++ [ inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t14 ];
          config = ./hosts/nixos/configuration.nix;
        };
        nixpc = utils.mkDesktopSystem {
          inherit system overlays modules;
          config = ./hosts/nixpc/configuration.nix;
        };
      };
    };
}

{
  description = "jaysa nixos config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur.url = "github:nix-community/NUR";
    nixvim.url = "github:nix-community/nixvim";
    claude-code.url = "github:sadjow/claude-code-nix";
    jovian.url = "github:Jovian-Experiments/Jovian-NixOS";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    jaysa-web = {
      url = "github:jaysa68/jaysa.net-web";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    jaysa-blog = {
      url = "github:jaysa68/jaysa.net-blog";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pinry = {
      url = "github:jaysa68/pinry";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      nur,
      nixvim,
      claude-code,
      jovian,
      nix-minecraft,
      disko,
      agenix,
      ...
    }:
    let
      system = "x86_64-linux";

      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/${host}
            jovian.nixosModules.default # steam deck presets
            disko.nixosModules.disko
            agenix.nixosModules.default
            nix-minecraft.nixosModules.minecraft-servers
            {
              nixpkgs.overlays = [
                nur.overlays.default
                claude-code.overlays.default
                nix-minecraft.overlay
              ];
            }
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.sharedModules = [ nixvim.homeModules.nixvim ];
              home-manager.users.jaysa.imports = [ ./home ];
            }
          ];
        };
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;
      nixosConfigurations = nixpkgs.lib.genAttrs [ "aiko" "venus" "abia" "nikki" "tiffany" ] mkHost;
    };
}

{
  description = "Konfigurasi NixOS: Mac (MacBookPro12,1) dan MSI";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    apklayer = {
      url = "github:erfanoabdi/apklayer";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";

      # Optional but recommended to limit the size of your system closure.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";
    zapfast.url = "github:crmne/zapfast";
    bat.url = "github:sharkdp/bat";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      # Semua host memakai konfigurasi bersama (modules/), lalu menambahkan
      # folder ./hosts/<nama> yang berisi hardware-configuration.nix + setting
      # khusus mesin tersebut.
      mkHost = host: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          ./hosts/${host}

          # Home Manager untuk user kupyadoel
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.kupyadoel = import ./home;
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        # hardware-configuration.nix sengaja TIDAK di-commit (lihat .gitignore),
        # jadi pakai "path:" supaya flake membaca file yang tidak di-track Git.
        #
        # Di Mac: nixos-rebuild switch --flake path:/etc/nixos#mac
        mac = mkHost "mac";

        # Di MSI: nixos-rebuild switch --flake path:/etc/nixos#msi
        # (jalankan DI mesin MSI, karena hardware-configuration.nix-nya khusus)
        msi = mkHost "msi";
      };
    };
}

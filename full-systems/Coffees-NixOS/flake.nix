{
  description = "Coffees NixOS System Configuration ❄️";

  inputs = {
    claude-desktop-nix = {
      url = "github:tomsch/claude-desktop-nix";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };

    # Home Manager configuration
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Recursively imports every module under ./modules
    import-tree = {
      url = "github:vic/import-tree";
    };

    # Look multi-function launcher managed by Home Manager
    look = {
      url = "github:kunkka19xx/look";
    };

    # Nix Datifier flake
    nixdatifier = {
      url = "github:Muddyblack/nixdatifier";
    };

    # Nix Index Database Nix Configuration
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nix Packages Stable Branch URL
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-26.11";
    };

    # Nix Packages Unstable Branch URL
    nixpkgs-unstable = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    # NVF Neovim Nix configuration flake
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Sops-Nix configuration
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Stylix Nix Module URL
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # treefmt-nix Module URL
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen Browser Twilight package flake
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
    };
  };

  outputs = inputs @ {
    flake-parts,
    import-tree,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [
        (inputs.import-tree ./modules)
        ./hosts/Coffees-NixOS
      ];
    };
}

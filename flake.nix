{
  description = "Meu NixOS com Umbriel, Noctalia e Luciole";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs = { self, nixpkgs, luciole, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
        luciole.nixosModules.default
      ];
    };
  };
}

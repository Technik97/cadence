{
  description = ".NET 9 development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      
      dotnet_sdk = (with pkgs.dotnetCorePackages; combinePackages [
        sdk_9_0
      ]);
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          dotnet_sdk
        ];

        shellHook = ''
          echo "Welcome to your .NET 9 development environment!"
          echo "Dotnet version: $(dotnet --version)"
          
          # Set up environment variables
          export DOTNET_ROOT=${dotnet_sdk}
          export PATH="$PATH:$HOME/.dotnet/tools"
        '';
      };
    };
}

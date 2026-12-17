{
  description = "Development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            python3
            uv
            ruff
            pyright
          ];
          # Nix manages Python binaries instead of UV
          env = {
            UV_PYTHON = "${pkgs.python3}/bin/python";
            UV_PYTHON_DOWNLOADS = "never";
          };
        };
      });
    };
}

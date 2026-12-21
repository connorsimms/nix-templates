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
      devShells = forAllSystems (
        pkgs:
        let
          llvm = pkgs.llvmPackages_23;
        in
        {
          default = pkgs.mkShell.override { stdenv = llvm.stdenv; } {
            packages = [
              llvm.clang-tools
              llvm.lldb
              pkgs.cmake
              pkgs.ninja
              pkgs.pkg-config
            ]
            ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.gdb ];

            buildInputs = [ pkgs.gtest ];

            hardeningDisable = [ "fortify" ];
          };
        }
      );
    };
}

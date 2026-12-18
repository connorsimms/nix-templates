# nix-templates

Project templates with Nix flake devShells and generic tool configs.

## Usage

```sh
# into the current directory
nix flake init -t github:connorsimms/nix-templates#minimal

# into a new directory
nix flake new my-project -t github:connorsimms/nix-templates#minimal
```

Then `nix develop` (or `direnv allow` w/ `.envrc`).

| Template  | Contents |
|-----------|----------|
| `minimal` | Bare devShell w/ `.gitignore` |
| `cpp`     | clang toolchain, CMake + Ninja, `.clangd`, `.clang-tidy`, `.clang-format`, `CMakeLists.txt` |
| `python`  | python3, uv, ruff, pyright, starter `pyproject.toml` |

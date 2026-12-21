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

## Templates

### `minimal`
A bare devShell with a starter `.gitignore`.
Ideal for projects that don't fit any other template layouts.

### `cpp`
A (slightly opinionated) C++23 CMake project that includes:
- LLVM toolchain (`clang`, `clangd`, `clang-tidy`, `clang-format`, `lldb`)
- CMake + Ninja integration
- GTest, found via `find_package`
- `CMakePresets.json` for common build configurations

By default, dependencies come from the Nix devShell.

### `python`
A Python project with python3, uv, ruff, pyright and a starter `pyproject.toml`.

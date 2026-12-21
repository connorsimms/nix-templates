# myproject

## Setup

> Delete this section once done.

Rename the placeholder project name:

```sh
grep -rl --exclude-dir={.git,build} myproject . | xargs sed -i 's/myproject/<name>/g'
mv include/myproject include/<name>
```

## Requirements

- CMake ≥ 3.26 
- Ninja
- C++23 compiler
- GTest

## Building

```sh
cmake --preset debug
cmake --build --preset debug
ctest --preset debug
```

Configuring `debug` writes `build/debug/compile_commands.json`.

## Presets

| Preset    | Purpose |
|-----------|---------|
| `debug`   | Debug build |
| `release` | Release build |
| `asan`    | Debug + AddressSanitizer/UndefinedBehaviorSanitizer |
| `tidy`    | Debug + clang-tidy during the build |
| `ci`      | `asan` + warnings as errors |
| `ci-tidy` | `tidy` + warnings as errors |

Run the full CI sequence with `cmake --workflow --preset ci`.

Local overrides go in `CMakeUserPresets.json` (not checked into VC).

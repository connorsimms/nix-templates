{
  description = "Project templates with Nix devShells";

  outputs =
    { self }:
    {
      templates = {
        cpp = {
          description = "Basic C++ project: clang-based";
          path = ./templates/cpp;
        };

        python = {
          description = "Basic Python project: uv-based";
          path = ./templates/python;
        };

        minimal = {
          description = "A bare devShell setup";
          path = ./templates/minimal;
        };

        default = self.templates.minimal;
      };
    };
}

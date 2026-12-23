{
  description = "Native x86-64 assembly development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          nasm
          nasmfmt
          asm-lsp
          binutils
          gcc
          gnumake
          gdb
          strace
          ltrace
          hexyl
          elfutils
          fish
        ];

        shellHook = ''
          export NVIM_DEV_LANGUAGE=asm
          if [[ $- == *i* ]]; then
            exec ${pkgs.fish}/bin/fish
          fi
        '';
      };
    };
}

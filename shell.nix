{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
    buildInputs = with pkgs; [
            python3
            glfw
            cmake
            ninja
            pkg-config
    ];
}

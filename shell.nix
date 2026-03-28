{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
    buildInputs = with pkgs; [
            glfw
            cmake
            ninja
            pkg-config
    ];
}

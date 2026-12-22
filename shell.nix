{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  packages = with pkgs; [
    verilator
    iverilog
    surfer
    yosys
    nextpnr
    icestorm
    openfpgaloader
    python3Packages.apycula
    gnumake
    verible
  ];
}

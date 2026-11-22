{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        john = pkgs.john.overrideAttrs (old: {
          version = "bleeding-jumbo-2026-04-12";
          src = pkgs.fetchFromGitHub {
            owner = "openwall";
            repo = "john";
            rev = "f514ece8ec4ae5e38ad75aaa322eac86d73dcd76";
            sha256 = "sha256-zO1/KUJe3LvYCGlwVpNg5uDwPRD0ql/7anErb7tywC0=";
          };
          patches = [ ];
        });
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            # network
            nmap
            rustscan
            aircrack-ng

            # forensics
            binwalk
            exiftool
            foremost
            wireshark

            # pwn
            gdb
            exploitdb

            # rev
            ghidra-bin

            # crypto
            hashcat
            john

            # misc
            keepassxc
            weechat

            # web
            # burpsuite
          ];
        };
      }
    );
}

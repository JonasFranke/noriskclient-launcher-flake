{
  description = "Noriskclient-launcher flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        noriskclient-launcher = pkgs.appimageTools.wrapType2 {
          pname = "noriskclient-launcher-appimage";
          version = "0.6.12";

          src = pkgs.fetchurl {
            url = "https://github.com/NoRiskClient/noriskclient-launcher/releases/download/v0.6.12/NoRiskClient-Linux.AppImage";
            sha256 = "sha256-mriKqFN3qEtiwf+jzGQ8gD34sWh/A34L/hVDlKCtdoE=";
          };
          
          extraPkgs = pkgs: with pkgs; [
            gtk3
            glib
            libdbusmenu
            libappindicator
            libayatana-appindicator
            librsvg
            gdk-pixbuf
            
          ];
        };
      in
      {
        packages.noriskclient-launcher = noriskclient-launcher;
        defaultPackage = noriskclient-launcher;
      }
    );
}


{
  description = "Rellikeht's build of suckless slock";

  inputs = {
    # {{{
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  }; # }}}

  outputs = {
    # {{{
    self,
    nixpkgs,
    flake-utils,
  }:
  # }}}
    flake-utils.lib.eachSystem
    flake-utils.lib.allSystems
    # [
    #   "x86_64-linux"
    #   "i686-linux"
    #   "aarch64-linux"
    #   "armv7l-linux"
    # ]
    (system: let
      # {{{
      pkgs = nixpkgs.legacyPackages.${system};
      name = "slock";
      src = self;
      # }}}
    in {
      packages.default = pkgs.stdenv.mkDerivation {
        inherit name system src;

        # {{{
        PREFIX = "$(out)";
        CC = pkgs.stdenv.cc;
        # }}}

        buildInputs = with pkgs; [
          # {{{
          # xorg.libX11
          xorg.libXrandr
          xorg.libXext
          libxcrypt
          xorg.libXft
          xorg.libXinerama
          imlib2
          linux-pam
        ]; # }}}

        buildPhase =
          # {{{
          ''
            sh patch.sh
            cd patched
            make clean
            make
          '';
        # }}}

        installPhase =
          # {{{
          ''
            mkdir -p $out/bin
            make install
            # chmod u+s $out/bin/slock
          '';
        # }}}

        meta = with pkgs.lib; {
          # {{{
          homepage = "https://tools.suckless.org/slock";
          description = "Suckless slock, Rellikeht's build";
          license = licenses.mit;
          mainProgram = "slock";
          maintainers = ["Rellikeht"];
          platforms = platforms.unix;
        }; # }}}
      };
    });
}

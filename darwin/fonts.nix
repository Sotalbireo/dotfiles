{ lib, pkgs, ... }:
let
  # https://github.com/kb10uy/MomiageMono
  version = "1.4-20260913";

  momiageMono = pkgs.stdenvNoCC.mkDerivation {
    pname = "momiage-mono";
    inherit version;

    src = pkgs.fetchurl {
      url = "https://github.com/kb10uy/MomiageMono/releases/download/v${version}/MomiageMono-${version}.zip";
      sha256 = "3bdf813b534c9542a412cfb2af2d33068836528162677489f9e72a71f1823766";
    };

    nativeBuildInputs = [ pkgs.unzip ];
    sourceRoot = ".";

    installPhase = ''
      runHook preInstall
      find . -type f -iname '*.ttf' -exec install -Dm644 -t $out/share/fonts/truetype {} +
      runHook postInstall
    '';

    meta.license = lib.licenses.ofl;
  };
in
{
  fonts.packages = [ momiageMono ];
}

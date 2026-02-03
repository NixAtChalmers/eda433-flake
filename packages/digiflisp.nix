{
  stdenv,
  fetchurl,
  lib,
  autoPatchelfHook,
}:
stdenv.mkDerivation {
  pname = "digiflisp";
  version = "2.08";

  src = fetchurl {
    url = "https://www.gbgmv.se/dl/linux/digiflisp_2.08.tar.gz";
    hash = "sha256-p7Cjrvjq/lw7evbyJK18fAbKwqPjC1JTQxOpq79e+D0=";
  };

  sourceRoot = ".";

  nativeBuildInputs = [ autoPatchelfHook ];

  phases = ["unpackPhase" "installPhase"];

  unpackPhase = ''
      runHook preUnpack
      mkdir -p ./digiflisp
      tar -xf $src -C ./digiflisp
      runHook postUnpack
  '';

  installPhase = ''
      runHook preInstall
      ls -la
      cd digiflisp
      install -m755 -D digiflisp $out/bin/digiflisp
      runHook postInstall
  '';

  meta = {
    description = "Simulation tool for Digiflisp";
    homepage = "https://www.gbgmv.se/studies.html";
    license = lib.licenses.unfree;
    longDescription = ''
         A simulation tool for the FLISP processor used in the EDA433 Introduction
      to computer engineering course.
    '';
    mainProgram = "digiflisp";
  };
}

{
  stdenv,
  fetchurl,
  unzip,
}:
stdenv.mkDerivation {
  pname = "rime-yuhaostar";
  version = "v3.13.0";
  src = fetchurl {
    url = "https://github.com/forfudan/yuhao-ime-release/releases/download/v3.13.0/xingchen_v3.13.0.zip";
    name = "xingchen_v3.13.0.zip";
    sha256 = "sha256-Y9WQiDy/I1cipHAjanC+vFRA6ZkbMKooQXarT1cdrNA=";
  };
  nativeBuildInputs = [ unzip ];

  sourceRoot = "schema";

  patches = [
    ./key_binder.patch
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/rime-data
    cp -rt $out/share/rime-data -- ./*
    rm $out/share/rime-data/default.custom.yaml

    runHook postInstall
  '';
}

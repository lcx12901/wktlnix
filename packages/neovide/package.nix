{
  lib,
  rustPlatform,
  clangStdenv,
  fetchFromGitHub,
  linkFarm,
  fetchgit,
  runCommand,
  gn,
  neovim,
  ninja,
  makeWrapper,
  pkg-config,
  python3,
  removeReferencesTo,
  SDL2,
  fontconfig,
  libxrandr,
  libxi,
  libxext,
  libxcursor,
  libx11,
  libglvnd,
  libxkbcommon,
  wayland,
}:

rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
  pname = "neovide";
  version = "2026-12-11";

  src = fetchFromGitHub {
    owner = "neovide";
    repo = "neovide";
    rev = "e91965a4a9de92a3e95eb776b191ef9cccb071b4";
    hash = "sha256-M4DT81MLkYKCGm4anf2HlkuXcXX7BNHrDRdTeYPnstc=";
  };

  cargoHash = "sha256-SJ7CFUMZSpXj1j1wjwQDI6Qrzr6Yw5eMIZkvasZibu4=";

  env = {
    SKIA_SOURCE_DIR =
      let
        repo = fetchFromGitHub {
          owner = "rust-skia";
          repo = "skia";
          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
          tag = "m158.4";
          hash = "sha256-kVjgrO1FbJScLVgNIvKsSWVq5PAPjTaIf039lofE/7U=";
        };
        # The externals for skia are taken from skia/DEPS
        externals = linkFarm "skia-externals" (
          lib.mapAttrsToList (name: value: {
            inherit name;
            path = fetchgit value;
          }) (lib.importJSON ./skia-externals.json)
        );
      in
      runCommand "source" { } ''
        cp -R ${repo} $out
        chmod -R +w $out
        ln -s ${externals} $out/third_party/externals
      '';

    SKIA_GN_COMMAND = "${gn}/bin/gn";
    SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
  };

  nativeBuildInputs = [
    makeWrapper
    pkg-config
    python3 # skia
    removeReferencesTo
  ];

  nativeCheckInputs = [ neovim ];

  # 新增测试 failed_restart_clears_exitreason_on_surviving_server 在 nvim 0.13
  # 下永久阻塞（8 分钟以上无响应，进程仍存活），CI 用的是更旧的 neovim；
  # 跳过该用例，其余测试照常运行。
  checkFlags = [
    "--skip"
    "bridge::session::tests::failed_restart_clears_exitreason_on_surviving_server"
  ];

  buildInputs = [
    SDL2
    fontconfig
    rustPlatform.bindgenHook
  ];

  postFixup =
    let
      libPath = lib.makeLibraryPath [
        libglvnd
        libxkbcommon
        libx11
        libxcursor
        libxext
        libxrandr
        libxi
        wayland
      ];
    in
    ''
      # library skia embeds the path to its sources
      remove-references-to -t "$SKIA_SOURCE_DIR" \
        $out/bin/neovide
      wrapProgram $out/bin/neovide \
        --add-flags "--no-startup-message-capture" \
        --prefix LD_LIBRARY_PATH : ${libPath}        
    '';

  postInstall = ''
    for n in 16x16 32x32 48x48 256x256; do
      install -m444 -D "assets/neovide-$n.png" \
        "$out/share/icons/hicolor/$n/apps/neovide.png"
    done
    install -m444 -Dt $out/share/icons/hicolor/scalable/apps assets/neovide.svg
    install -m444 -Dt $out/share/applications assets/neovide.desktop
  '';

  disallowedReferences = [ finalAttrs.env.SKIA_SOURCE_DIR ];
})

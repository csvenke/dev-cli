{
  lib,
  stdenv,
  fetchurl,
  makeWrapper,
  clang,
}:

let
  version = "0.0.22";

  sources = {
    x86_64-linux = {
      host = "linux-x86_64";
      sha256 = "f2189452575967f00d754e8a9c67dc6a915f9d8e8110b65514dcf52547e20b7b";
    };
    aarch64-linux = {
      host = "linux-arm64";
      sha256 = "2a40114ff137097ea3910351f8859762712af567d5d4387ccf92ed15071da468";
    };
    aarch64-darwin = {
      host = "macos-arm64";
      sha256 = "c25990eff1787df0a1be04a66173f5f46c32d0c9c90766ec3b28a70d6f17d5c4";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system for blood: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "blood";
  inherit version;

  src = fetchurl {
    url = "https://github.com/anomalyco/blood/releases/download/v${version}/blood-${version}-${source.host}.tar.gz";
    inherit (source) sha256;
  };

  sourceRoot = ".";

  nativeBuildInputs = [
    makeWrapper
  ];

  # Blood validates std-store/sysroot.k2 against its own executable bytes
  # (/proc/self/exe), so mutating the ELF with patchelf or strip breaks
  # std-store loading. On NixOS, enable programs.nix-ld.enable for the
  # standard glibc dynamic linker.
  dontConfigure = true;
  dontBuild = true;
  dontPatchELF = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/libexec/blood" "$out/bin"
    install -m 0755 blood "$out/libexec/blood/blood"
    cp -r std-store "$out/libexec/blood/std-store"

    # Default BLOOD_CC to Nix's wrapped clang (16+ required by Blood) and
    # BLOOD_STD_STORE to the bundled std-store so the toolchain is self-contained.
    makeWrapper "$out/libexec/blood/blood" "$out/bin/blood" \
      --set-default BLOOD_STD_STORE "$out/libexec/blood/std-store" \
      --set-default BLOOD_CC "${clang}/bin/clang"

    runHook postInstall
  '';

  meta = {
    description = "The Blood programming language compiler and toolchain";
    homepage = "https://blood-lang.org";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames sources;
    mainProgram = "blood";
  };
}

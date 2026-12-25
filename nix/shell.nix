{
  mkShell,
  nixd,
  clang,
  blood,
}:

mkShell {
  packages = [
    blood
    clang
    nixd
  ];

  shellHook = ''
    export BLOOD_CC="''${BLOOD_CC:-${clang}/bin/clang}"
    export BLOOD_STD_STORE="''${BLOOD_STD_STORE:-${blood}/libexec/blood/std-store}"
  '';
}

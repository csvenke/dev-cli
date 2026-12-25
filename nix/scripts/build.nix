{
  writeShellApplication,
  blood,
  clang,
}:

writeShellApplication {
  name = "build";
  runtimeInputs = [
    blood
    clang
  ];
  text = ''
    mkdir -p dist
    blood build dev.main -o dist/dev "$@"
  '';
}

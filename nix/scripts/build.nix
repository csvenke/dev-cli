{
  writeShellApplication,
  blood,
  clang,
  git,
}:

writeShellApplication {
  name = "build";
  runtimeInputs = [
    blood
    clang
    git
  ];
  text = ''
    blood pkg fetch
    mkdir -p dist
    blood build dev.main -o dist/dev "$@"
  '';
}

{
  writeShellApplication,
  blood,
  clang,
  git,
}:

writeShellApplication {
  name = "test";
  runtimeInputs = [
    blood
    clang
    git
  ];
  text = ''
    blood pkg fetch
    blood test "$@"
  '';
}

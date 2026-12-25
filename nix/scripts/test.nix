{
  writeShellApplication,
  blood,
  clang,
}:

writeShellApplication {
  name = "test";
  runtimeInputs = [
    blood
    clang
  ];
  text = ''
    blood test "$@"
  '';
}

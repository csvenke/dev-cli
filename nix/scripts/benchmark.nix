{
  writeShellApplication,
  blood,
  clang,
}:

writeShellApplication {
  name = "benchmark";
  runtimeInputs = [
    blood
    clang
  ];
  text = ''
    blood bench "$@"
  '';
}

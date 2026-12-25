{
  writeShellApplication,
  blood,
  clang,
  git,
}:

writeShellApplication {
  name = "benchmark";
  runtimeInputs = [
    blood
    clang
    git
  ];
  text = ''
    blood pkg fetch
    blood bench "$@"
  '';
}

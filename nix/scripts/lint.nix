{
  writeShellApplication,
  blood,
  clang,
}:

writeShellApplication {
  name = "lint";
  runtimeInputs = [
    blood
    clang
  ];
  text = ''
    blood check
    blood lint
  '';
}

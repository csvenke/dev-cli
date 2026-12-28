{
  writeShellApplication,
  blood,
  clang,
  git,
}:

writeShellApplication {
  name = "lint";
  runtimeInputs = [
    blood
    clang
    git
  ];
  text = ''
    blood pkg fetch
    blood check
    blood lint src/
  '';
}

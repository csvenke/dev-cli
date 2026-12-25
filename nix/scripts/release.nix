{
  writeShellApplication,
  git,
  svu,
  blood,
  clang,
}:

writeShellApplication {
  name = "release";
  runtimeInputs = [
    git
    svu
    blood
    clang
  ];
  text = ''
    NEXT_TAG=$(svu next)

    if [ -n "$(git tag -l "$NEXT_TAG")" ]; then
      echo "Tag $NEXT_TAG already exists, skipping release"
      exit 0
    fi

    blood pkg fetch
    mkdir -p dist
    blood build dev.main -o dist/dev
    git tag "$NEXT_TAG"
    git push --tags
  '';
}

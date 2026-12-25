{
  lib,
  writeShellApplication,
  blood,
  clang,
  coreutils,
  git,
}:

let
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../package.blood
      ../package.lock
      ../src/main.blood
      ../src/app.blood
      ../src/discover.blood
      ../src/filter.blood
      ../src/terminal.blood
      ../src/tui/model.blood
      ../src/tui/run.blood
    ];
  };
in
writeShellApplication {
  name = "dev";
  runtimeInputs = [
    blood
    clang
    coreutils
    git
  ];
  text = ''
    cache_root="''${XDG_CACHE_HOME:-$HOME/.cache}/dev-cli"
    src_id="$(basename "${src}")"
    bin_dir="$cache_root/$src_id"
    bin="$bin_dir/dev"

    if [ ! -x "$bin" ]; then
      mkdir -p "$bin_dir"
      tmp="$(mktemp -d)"
      trap 'rm -rf "$tmp"' EXIT
      cp -r "${src}/." "$tmp/"
      chmod -R u+w "$tmp"
      (
        cd "$tmp"
        blood pkg fetch >&2
        blood build dev.main -o "$bin.tmp.$$" >&2
      )
      mv "$bin.tmp.$$" "$bin"
      rm -rf "$tmp"
      trap - EXIT
    fi

    exec "$bin" "$@"
  '';
}

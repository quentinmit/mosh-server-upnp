{ rustPlatform
, nix-gitignore
, buildType ? "release"
, stdenv
, lib
, libiconv
, _arg'src ? nix-gitignore.gitignoreSourcePure [ ./.gitignore ''
  /.github
  /.git
  *.nix
'' ] ./.
}: with lib; let
  cargoToml = importTOML ./Cargo.toml;
in rustPlatform.buildRustPackage {
  pname = cargoToml.package.name;
  version = cargoToml.package.version;

  buildInputs = optionals stdenv.hostPlatform.isDarwin [ libiconv ];

  src = _arg'src;
  cargoHash = "sha256-9ZXtaSfCf+lY+9A3/TE9v6uf1aHZ/Jcxdgybri4WZrw=";
  inherit buildType;

  doCheck = false;

  meta = {
    platforms = platforms.unix;
  };
}

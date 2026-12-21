# bwbio unlocks the Bitwarden CLI with biometrics, so chezmoi templates can
# read vault secrets. nixpkgs doesn't package it. Its npm tarball has no
# dependencies, so this wraps the published script with nixpkgs' node. Review
# its source before raising this pin.
{
  bitwarden-cli,
  fetchurl,
  lib,
  makeWrapper,
  nodejs,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "bitwarden-cli-bio";
  version = "1.4.4";

  src = fetchurl {
    url = "https://registry.npmjs.org/bitwarden-cli-bio/-/bitwarden-cli-bio-${finalAttrs.version}.tgz";
    hash = "sha512-zDY0BZO5UIPlwnWE9eUmi8FsWXzY4kTJ+lyFziDHZcHuALbaKnF66vOpe77/glL0+syF95RSrZHWl8bbuXZcUQ==";
  };

  nativeBuildInputs = [makeWrapper];

  # package.json marks dist/index.js as an ES module, so node needs it alongside
  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/bitwarden-cli-bio
    cp -r package.json dist $out/lib/bitwarden-cli-bio/
    makeWrapper ${lib.getExe nodejs} $out/bin/bwbio \
      --add-flags $out/lib/bitwarden-cli-bio/dist/index.js \
      --suffix PATH : ${lib.makeBinPath [bitwarden-cli]}
    runHook postInstall
  '';

  meta = {
    description = "Biometric unlock for the Bitwarden CLI through the desktop app";
    homepage = "https://github.com/jeanregisser/bitwarden-cli-bio";
    license = lib.licenses.mit;
    mainProgram = "bwbio";
    inherit (nodejs.meta) platforms;
  };
})

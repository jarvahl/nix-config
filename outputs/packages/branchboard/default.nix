{
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage {
  buildPhase = "npm -w branchboard run build";
  dontNpmBuild = true;

  installPhase = ''
    mkdir -p "$out/lib/branchboard"
    cp -r packages/cli/bin packages/cli/dist packages/cli/package.json "$out/lib/branchboard/"
    makeWrapper ${nodejs_22}/bin/node "$out/bin/branchboard" \
      --add-flags "$out/lib/branchboard/bin/branchboard.mjs"
  '';

  name = "branchboard";
  npmDepsHash = "sha256-WNf8oEvt+KULHu066x0KoOfdwpveuDuVxNiSZky19+Q=";
  patches = [ ./0001-add-pi-runtime.patch ];

  src = fetchFromGitHub {
    hash = "sha256-i+YKHyV0GCNgOmcKM5mFwexqdew+LMn0mRv0kbmLEPM=";
    owner = "sidorovrv";
    repo = "BranchBoard";
    rev = "670ac953a5fea3372fef82e875185df6ceb1e189";
  };

  version = "0.4.0";
}

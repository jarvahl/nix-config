{ python3Packages, writeShellApplication }:

let
  python = python3Packages.python.withPackages (packages: [
    packages.fastmcp
  ]);
in
writeShellApplication {
  name = "branchboard-mcp";
  runtimeInputs = [ python ];
  text = ''
    exec ${python}/bin/python ${./server.py}
  '';
}

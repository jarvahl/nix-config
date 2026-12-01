{ inputs, ... }:
{
  den.default.nixos.nixpkgs.overlays = [
    (import "${inputs.nur}/overlay.nix")
  ];

  flake-file.inputs.nur = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:jarvahl/nur-packages";
  };
}

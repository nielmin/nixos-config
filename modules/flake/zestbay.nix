{ inputs, ... }: {
  flake-file.inputs.zestbay = {
    url = "github:lemonxah/zestbay/v1.5.2?dir=pkg/nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}

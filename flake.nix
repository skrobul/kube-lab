{
  description = "K3s KVM lab";

  inputs = { nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          qemu
          libvirt
          virt-manager
          cloud-utils
          openssh
          curl
          jq
          yq
          kubectl
          gnumake
        ];
      };
    };
}

{
  description = "realesrgan: image/video restoration/enhancement software";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      realesrgan = pkgs.stdenv.mkDerivation rec {
        pname = "realesrgan";
        version = "0.2.5";
        src = pkgs.fetchzip {
          url = "https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.5.0/realesrgan-ncnn-vulkan-20220424-ubuntu.zip";
          hash = "sha256-1YiPzv1eGnHrazJFRvl37+C1F2xnoEbN0UQYkxLT+JQ=";
          stripRoot = false;
        };
        nativeBuildInputs = [
          pkgs.autoPatchelfHook
        ];
        buildInputs = [
          pkgs.stdenv.cc.cc
          pkgs.vulkan-loader
          pkgs.libgcc
        ];
        installPhase = ''
          mkdir -p $out/bin
          mkdir -p $out/bin/models
          install -Dm755 ${src}/realesrgan-ncnn-vulkan $out/bin/realesrgan
          cp -rf ${src}/models/* $out/bin/models/
        '';
      };

      default = inputs.self.packages.${system}.realesrgan;
    }) inputs.nixpkgs.legacyPackages;
  };
}

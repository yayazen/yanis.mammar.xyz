{
  description = "Build my XYZ page";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    resume.url = "github:yayazen/cv";
  };

  outputs =
    {
      self,
      nixpkgs,
      resume,
      ...
    }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      packages.x86_64-linux.xyz = pkgs.haskellPackages.callCabal2nix "xyz" ./. { };

      packages.x86_64-linux.site = pkgs.stdenv.mkDerivation {
        name = "yanis.mammar.xyz";
        
        LANG = "en_US.UTF-8";
        LC_ALL = "en_US.UTF-8";
        LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
        
        src = ./.;
        buildInputs = [
          self.packages.x86_64-linux.xyz
        ];
        
        phases = [
          "buildPhase"
          "installPhase"
        ];
        
        buildPhase = ''
          cp -r $src buildDir
          chmod -R +w buildDir
          mkdir -p buildDir/external
          cp -r ${resume.packages.x86_64-linux.default}/assets/css/resume.css buildDir/assets/css/resume.css
          cp -r ${resume.packages.x86_64-linux.default}/*.html buildDir/

          cd buildDir
          site build
          ls -l
        '';
        
        installPhase = ''
          mv docs $out
          echo "yanis.mammar.xyz" > $out/CNAME
        '';
      };

      packages.x86_64-linux.default = self.packages.x86_64-linux.xyz;

      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = [ self.packages.x86_64-linux.xyz ];
      };
    };
}

{pkgs, ...}: {
  imports = [./skills];

  home.packages = with pkgs; [
    opencode
  ];
}

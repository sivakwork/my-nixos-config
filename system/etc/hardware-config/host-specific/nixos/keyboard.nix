{
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.variant = "dvp";
  console.useXkbConfig = true;

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        capslock = "leftmeta";
      };
    };
  };
}
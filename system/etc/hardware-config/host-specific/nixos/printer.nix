{pkgs, ...}:
{
  services.printing = {
    enable = true;
    drivers = [
      pkgs.gutenprint       # General drivers for many vendors
      pkgs.brlaser          # For Brother printers
    ];
  };   
}
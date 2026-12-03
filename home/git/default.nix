{ ... }:
{
  programs.git = {
    enable = true;
    settings.user = {
        email = "82090488+SayaIsumo@users.noreply.github.com";
        name = "Saya Isumo";
    };
    signing = {
      format = "openpgp";
      # key is per-host (GPG keys live on each machine): see hosts/<host>/default.nix
      signByDefault = true;
    };
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };
}

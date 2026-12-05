{
  flake.modules.nixos.networking-dns = {
    # Enable Encrypted DNS
    networking = {
      nameservers = ["127.0.0.1" "[::1]"];
      # If using dhcpcd:
      dhcpcd.enable = true; # disable, because enabled by default
      dhcpcd.extraConfig = "nohook resolv.conf";
      # If using NetworkManager:
      networkmanager.dns = "none";

      # If using iwd:
      wireless.iwd.settings.Network.NameResolvingService = "none";
    };
 
      # If using resolvconf:
      resolvconf = {
        enable = true; # FIXME remember to delete /etc/resolv.conf if you disable `resolvconf`
        useLocalResolver = true;
      };

    services.resolved = {
      enable = false;
    };

    services.dnscrypt-proxy = {
      enable = true;
      settings = {
        listen_addresses = ["127.0.0.1:53" "[::1]:53"];
        ipv6_servers = false;
        require_dnssec = true;
        sources.public-resolvers = {
          urls = [
            "https://raw.githubusercontent.com/DNSCrypt/dnscrypt-resolvers/master/v3/public-resolvers.md"
            "https://download.dnscrypt.info/resolvers-list/v3/public-resolvers.md"
          ];
          cache_file = "/var/lib/dnscrypt-proxy2/public-resolvers.md";
          minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
        };
        # You can choose a specific set of servers from https://github.com/DNSCrypt/dnscrypt-resolvers/blob/master/v3/public-resolvers.md
        server_names = ["nextdns" "cloudflare" "cloudflare-security"];
      };
    };
    systemd.services.dnscrypt-proxy2.serviceConfig = {
      StateDirectory = "dnscrypt-proxy";
    };
  };
}

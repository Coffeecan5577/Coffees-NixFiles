{
  flake.modules.nixos.security-sops = {
    sops = {
      defaultSopsFile = ../../secrets/secrets.yaml;
      defaultSopsFormat = "yaml";
      age = {
        # Empty on purpose: don't derive age keys from SSH host keys; use keyFile only
        sshKeyPaths = [];
        # This is using an age key that is expected to already be in the filesystem
        keyFile = "/home/coffeecan/.config/sops/age/keys.txt";
      };
      secrets."CCNA-Review/ntfy-topic" = {
        # This is the actual specification of the secrets.
        owner = "coffeecan";
        mode = "0400";
      };
    };
  };
}

{
  flake.modules.homeManager.applications-ccna-review-task = {config, lib, pkgs, ... }:
  let
    vault = "/home/coffeecan/Git-Repos/Coffees-Obsidian-Vaults/Coffee's Vault";
    topicPath = config.sops.secrets."CCNA-Review/ntfy-topic".path;

    script = pkgs.writeShellApplication {
    name = "ccna-review-check";
    runtimeInputs = with pkgs; [ curl gawk gnused gnugrep findutils coreutils ];
    text = ''
      vault=${vault}
      today=$(date +%F)

      due=()
      while IFS= read -r -d $'\0' f; do
        fm=$(tr -d '\r' < "$f" | awk '/^---$/{c++; next} c==1')
        if ! grep -q '^type: *ccna-review' <<<"$fm"; then continue; fi
        nr=$(sed -n 's/^next-review: *//p' <<<"$fm" | head -n1 | tr -d "\"' ")
        if [[ $nr =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] && [[ ! $nr > $today ]]; then
          due+=("$(basename "$f" .md)")
        fi
      done < <(find "$vault" -name '*.md' -not -path '*/.git/*' -print0)

      count=''${#due[@]}
      if [ "$count" -gt 0 ]; then
        curl -fsS --retry 5 --retry-delay 10 --retry-connrefused \
          -H "Title: CCNA review due ($count)" -H "Tags: books" \
          -d "$(printf '%s\n' "''${due[@]}")" "https://ntfy.sh/$(cat ${topicPath})"
      fi
    '';
  };
  in
  {
    systemd.user.services.ccna-review-check = {
      description = "Notify via ntfy when CCNA review notes are due";
      serviceConfig = {
        Type = "oneshot";
        ExecStart = lib.getExe script;
      };
    };

    systemd.user.timers.ccna-review-check = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "*-*-* 19:00:00";   # your study time
        Persistent = true;               # Runs at next login if it was missed
      };
    };
  };
}

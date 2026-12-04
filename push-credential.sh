#!/usr/bin/env bash
# Pushes an age key over to a remote machine.
# Usage: ./push-credential.sh <keyname> <user@host>
# NOTE: This breaks on systems that have passwordless sudo
set -euo pipefail
keyname="$1"
target="$2"

export BW_SESSION="${BW_SESSION:-$(bw unlock --raw)}"

key=$(bw get notes "sops-key/$keyname")
read -rsp "sudo password for $target: " pw
echo

printf "%s\n%s\n" "$pw" "$key" | ssh "$target" '
  sudo -k -S -p "" sh -c "
    install -d -m 700 -o root -g root /var/lib/sops-nix
    install -m 600 -o root -g root /dev/stdin /var/lib/sops-nix/key.txt
  "
'

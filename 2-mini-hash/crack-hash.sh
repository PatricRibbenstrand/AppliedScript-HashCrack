#!/usr/bin/env bash
# crack-hash.sh - knacker MD5-hashar (11 siffror) med hashcat mask-attack.
# Ovning 2, Applied Script (AS20).
#
# Anvandning:
#   ./crack-hash.sh <hashfil>
#   t.ex.  ./crack-hash.sh partner_passwords.txt
#
# Utan argument anvands my_passwords.txt (dina egna hashar).

set -euo pipefail

HASHFIL="${1:-my_passwords.txt}"
MASK='?d?d?d?d?d?d?d?d?d?d?d'   # 11 x ?d = 11 siffror (0-9)

if [[ ! -f "$HASHFIL" ]]; then
    echo "Hittar inte hashfilen: $HASHFIL" >&2
    exit 1
fi

# -m 0   = MD5
# -a 3   = mask-attack (brute force)
# --force kravs ofta i en VM utan riktig GPU (CPU/pocl-opencl)
echo "Knacker $HASHFIL ..."
hashcat -m 0 -a 3 --force "$HASHFIL" "$MASK"

echo
echo "Resultat (knackta losenord):"
hashcat -m 0 -a 3 --show "$HASHFIL" "$MASK"

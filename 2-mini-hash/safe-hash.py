#!/usr/bin/env python3
"""safe-hash.py - genererar 10 slumpmassiga 11-siffriga losenord
och skriver ut enbart deras MD5-hashar (en per rad)."""

import secrets
import hashlib

PWD_LGT = 11   # langd pa losenorden (for langt for rainbow tables)
NO_PASS = 10   # antal losenord

for _ in range(NO_PASS):
    password = "".join(secrets.choice("0123456789") for _
in range(PWD_LGT))
    print(hashlib.md5(password.encode()).hexdigest())

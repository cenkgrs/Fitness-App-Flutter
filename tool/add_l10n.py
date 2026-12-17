#!/usr/bin/env python3
"""Adds or updates app strings in every language at once.

usage: tool/add_l10n.py keys.json   (then: flutter gen-l10n)
keys.json: {"key": {"en": "...", "tr": "...", "de": "...", "es": "...",
"fr": "...", "placeholders": {"name": {"type": "String"}}}}
"""
import collections
import json
import re
import sys

LANGS = ["en", "tr", "de", "es", "fr"]
keys = json.load(open(sys.argv[1]), object_pairs_hook=collections.OrderedDict)
for key, entry in keys.items():
    missing = [l for l in LANGS if not entry.get(l)]
    assert not missing, f"{key}: missing {missing}"
    for lang in LANGS:
        used = set(re.findall(r"\{(\w+)[,}]", entry[lang]))
        wanted = set(entry.get("placeholders", {}))
        assert wanted <= used, f"{key}/{lang}: placeholders {wanted - used} unused"
for lang in LANGS:
    path = f"lib/l10n/app_{lang}.arb"
    data = json.load(open(path), object_pairs_hook=collections.OrderedDict)
    for key, entry in keys.items():
        data[key] = entry[lang]
        if lang == "en" and entry.get("placeholders"):
            data["@" + key] = {"placeholders": entry["placeholders"]}
    open(path, "w").write(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
print(f"wrote {len(keys)} keys")

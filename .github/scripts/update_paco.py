"""Sync new installs to the latest release in Paco's signed Sparkle feed."""
import base64
import hashlib
from pathlib import Path
import re
from urllib.request import urlopen
import xml.etree.ElementTree as ET

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

BASE = "https://paco-assets.kiok.jp"
KEY = Ed25519PublicKey.from_public_bytes(base64.b64decode("gABUgWAiCcWXCCAkCLki6BLgiwdyDd6Xv+Y5jHySufI="))
SPARKLE = "{http://www.andymatuschak.org/xml-namespaces/sparkle}"
CASK = Path("Casks/paco.rb")


def fetch(path):
    with urlopen(f"{BASE}/{path}", timeout=60) as response:
        return response.read()


def latest_release(feed):
    body, _, signature = feed.rpartition(b"<!-- sparkle-signatures:\n")
    match = re.fullmatch(rb"edSignature: (\S+)\nlength: (\d+)\n-->\s*", signature)
    if not match or int(match[2]) != len(body):
        raise ValueError("Invalid Sparkle feed signature block")
    KEY.verify(base64.b64decode(match[1], validate=True), body)

    # Withdrawal can make an earlier build the newest one still offered.
    items = ET.fromstring(body).findall("channel/item")
    item = max(items, key=lambda entry: int(entry.findtext(SPARKLE + "version")))
    version = item.findtext(SPARKLE + "shortVersionString")
    build = item.findtext(SPARKLE + "version")
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version) or not re.fullmatch(r"[1-9][0-9]*", build):
        raise ValueError("Invalid release version")
    path = f"releases/Paco-{version}-{build}.dmg"
    enclosure = item.find("enclosure")
    if enclosure.get("url") != f"{BASE}/{path}":
        raise ValueError("Unexpected DMG URL")
    return f"{version},{build}", path, base64.b64decode(enclosure.attrib[SPARKLE + "edSignature"], validate=True)


def main():
    version, path, signature = latest_release(fetch("appcast.xml"))
    current = CASK.read_text()
    stanza = re.search(r'^  version "([0-9.,]+)"\n  sha256 "[a-f0-9]{64}"$', current, re.MULTILINE)
    if not stanza:
        raise ValueError("Unexpected Cask format")
    if stanza[1] == version:
        print(f"Paco {version} is current")
        return

    dmg = fetch(path)
    KEY.verify(signature, dmg)
    digest = hashlib.sha256(dmg).hexdigest()
    updated = f'  version "{version}"\n  sha256 "{digest}"'
    CASK.write_text(current[:stanza.start()] + updated + current[stanza.end():])
    print(f"Paco {stanza[1]} -> {version}")


if __name__ == "__main__":
    main()

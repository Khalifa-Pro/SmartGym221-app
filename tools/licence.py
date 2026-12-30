"""Outil du VENDEUR. Il reste sur votre ordinateur, jamais sur la tablette.

  python licence.py init                      (une seule fois)
  python licence.py sign CODE "Nom salle"     (1 an à partir d'aujourd'hui)
  python licence.py sign CODE "Nom salle" 2028-03-31

Renouvellement : la même commande « sign » avec la nouvelle date.
Nécessite : pip install cryptography
"""
import base64
import csv
import datetime
import json
import pathlib
import sys
import uuid

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey

KEY = pathlib.Path.home() / "smartgym-licence.key"
REGISTER = pathlib.Path.home() / "smartgym-licences.csv"


def b64(data):
    return base64.urlsafe_b64encode(data).decode().rstrip("=")


def main(args):
    if args == ["init"]:
        if KEY.exists():
            sys.exit(f"La clé existe déjà : {KEY}")
        private = Ed25519PrivateKey.generate()
        KEY.write_bytes(private.private_bytes(
            serialization.Encoding.Raw,
            serialization.PrivateFormat.Raw,
            serialization.NoEncryption(),
        ))
        public = private.public_key().public_bytes(
            serialization.Encoding.Raw, serialization.PublicFormat.Raw)
        print(f"Clé privée enregistrée dans {KEY} : faites-en une copie sûre.")
        print(f"Clé publique à coller dans license.dart : {b64(public)}")
        return
    if len(args) in (3, 4) and args[0] == "sign":
        code, gym = args[1].strip().upper(), args[2]
        today = datetime.date.today()
        if len(args) == 4:
            expires = datetime.date.fromisoformat(args[3])
        else:
            # Un an ; le 29 février devient le 28.
            day = 28 if (today.month, today.day) == (2, 29) else today.day
            expires = today.replace(year=today.year + 1, day=day)
        private = Ed25519PrivateKey.from_private_bytes(KEY.read_bytes())
        payload = json.dumps({
            "id": uuid.uuid4().hex,
            "device": code,
            "type": "annual",
            "expires": expires.isoformat(),
        }).encode()
        new = not REGISTER.exists()
        with REGISTER.open("a", newline="", encoding="utf-8") as file:
            writer = csv.writer(file)
            if new:
                writer.writerow(["vendue_le", "salle", "code", "expire_le"])
            writer.writerow([today.isoformat(), gym, code, expires.isoformat()])
        print(f"Valable jusqu'au {expires.isoformat()}. Clé à envoyer :")
        print(f"{b64(payload)}.{b64(private.sign(payload))}")
        return
    sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])

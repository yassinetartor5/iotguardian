# Collecteur et détection — M2

Ce dossier reçoit le code de M2. Ce qui est convenu avec l'API (M3) :

- **Point d'entrée** : un paquet Python lancé par `python -m collector`
  (fichier `collector/__main__.py`). C'est ce que lance le service systemd
  `deploy/systemd/iotguardian-collector.service`.
- **Dépendances** : `collector/requirements.txt`, installées par `deploy/install.sh`.
- **Configuration** : variables lues dans `/etc/iotguardian/iotguardian.env`,
  dont `IOTG_API_URL` et `IOTG_INGEST_TOKEN`.
- **Envoi** : `client/iotg_client.py` (lot de mesures v1 chaque minute, puis signal de vie ;
  alertes avec leurs raisons). Contrat complet : `docs/api.md` et `docs/format-mesure-v1.md`.
- **Lecture de l'historique** pour l'apprentissage : `GET /api/v1/devices/{mac}/measurements`
  ou lecture seule de `/var/lib/iotguardian/iotguardian.db`.

# Règles de travail du dépôt

Quatre personnes, trois semaines : ces règles évitent de casser le travail des autres.

## Qui possède quoi

| Dossier | Responsable | Contenu |
| --- | --- | --- |
| `network/` | M1 | Point d'accès (hostapd), DHCP/DNS (dnsmasq), NAT et compteurs nftables, VPN |
| `collector/` | M2 | Collecteur de métadonnées et détection (règles, Isolation Forest) |
| `api/app/` (sauf `web/`), `schemas/`, `deploy/`, `.github/` | M3 | API, base, format v1, CI, Docker, déploiement |
| `api/app/web/`, `site/` | M4 | Application web privée, site vitrine |

Tout le monde peut proposer une modification partout, mais le responsable relit.

## La branche `main` est protégée

- On ne pousse jamais directement sur `main`.
- Chaque changement passe par une branche, puis une demande de fusion (pull request).
- La fusion exige : la CI verte (« Lint et tests ») et une relecture par un autre membre.
- On fusionne en « Squash and merge » : un commit propre par demande.

## Nommer les branches

`<type>/<sujet-court>`, par exemple `feat/api-alertes`, `fix/statut-fuseau`, `docs/readme-pi`.
Types : `feat` (fonction), `fix` (correction), `test`, `docs`, `ci`, `chore` (entretien).

## Avant d'ouvrir une demande de fusion

```bash
ruff check --fix . && ruff format .
pytest
```

Une demande = un sujet, de préférence moins de 300 lignes. Plus petit, c'est relu plus vite.

## Le format de mesure v1 ne change pas en silence

`schemas/measurement.v1.schema.json` est le contrat entre M2 (qui écrit) et M3/M4 (qui lisent).
Ajouter, renommer ou supprimer un champ = un format v2, décidé à quatre et annoncé.

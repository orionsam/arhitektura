# Deploy na Hetzner server

Sajt je statički (`public/index.html` + `public/data.json`). nginx ga servira iz `/var/www/arhitektura`, a GitHub Action ga kopira tamo preko SSH-a pri svakom push-u na `main`.

## 1. Deploy ključ (na svom računaru)
```bash
ssh-keygen -t ed25519 -N "" -C github-deploy -f arhitektura_deploy
```
Nastaju `arhitektura_deploy` (privatni, ide u GitHub) i `arhitektura_deploy.pub` (javni, ide na server).

## 2. Server (jednom, kao root)
Kopiraj folder `deploy/` na server i pokreni:
```bash
bash deploy/setup-server.sh arhitektura.tvojdomen.rs "$(cat arhitektura_deploy.pub)"
```
Kad DNS (A zapis) za domen pokazuje na IP servera:
```bash
certbot --nginx -d arhitektura.tvojdomen.rs
```

## 3. GitHub secrets
U repozitorijumu: Settings → Secrets and variables → Actions → New repository secret

| Ime | Vrednost |
|---|---|
| `DEPLOY_HOST` | IP adresa ili domen servera |
| `DEPLOY_USER` | `arhitektura` |
| `DEPLOY_KEY` | ceo sadržaj fajla `arhitektura_deploy` (privatni ključ) |
| `DEPLOY_KNOWN_HOSTS` | izlaz komande `ssh-keyscan -t ed25519 IP_SERVERA` |
| `DEPLOY_PORT` | samo ako SSH nije na portu 22 |

## 4. Deploy
Svaki push na `main` pokreće deploy. Ručno: Actions → „Deploy na Hetzner“ → Run workflow. Pre kopiranja Action proverava da su sve reference u `data.json` ispravne.

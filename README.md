# Arhitektura: mapa nadležnosti države (v0.2, nacrt)

Model države kao sistemske arhitekture. Problem građanina se rutira kroz organe kao „bug“ kroz sistem.

## Fajlovi
- `public/data.json`: jedini izvor podataka (organi, veze, problemi, tipovi bagova, izvori)
- `public/index.html`: interaktivna šema (čita `data.json`)

## Model podataka
| Ključ | Značenje |
|---|---|
| `cvorovi[]` | organ: `id`, `n` puno ime, `s` kratko ime, `l` nivo (0 Republika, 1 Grad, 2 GO, 3 građani), `c` grana (0–5), `d` nadležnost, `o` pravni osnov, `b` kako nastaje, `k` vrste (šabloni), `nez:1` nezavisan po dizajnu, `v:1` = treba proveriti |
| `veze[]` | `[od, ka, tip]`; tipovi su u `tipoviVeza` (bira, imenuje, rukovodi, nadzire, osniva, finansira, poverava, predlaze, koordinira, zalba, kontrolise, sudi, prijava) |
| `problemi[]` | stavke: `tip` (problem ili ideja), `koraci: [uloga, organ, opis]` (uloge u `uloge`), `bagovi: [tip, tekst]` (kod ideja: prepreke), `osnov`; ideje imaju i `akt` |
| `vrste{}` | šabloni odgovornosti po vrsti organa (jp, uprava, inspekcija, skupstina…): `odg[]` i `funkcije[]` |
| `odg` | obaveza: `t` tekst, `rok` (tekst, `"?"` = neprovereno, `null` = propis ne određuje), `sank` posledica, `izv` izvor, `ovl` = ovlašćenje |
| `funkcije[]` | `n`, `izbor`, `razr` (razrešenje), `mandat`, `odg[]` |
| `tipoviBagova[]` | arhitektura, proces, kapacitet, odgovornost: kako izgleda, lek, ko popravlja |

Lanac odgovornosti računa se automatski: najkraći put kroz veze bira/imenuje/rukovodi/osniva/nadzire od organa do birača.

## Šta mora da se proveri pre javne upotrebe
1. Podela komunalne inspekcije između Grada i GO Novi Beograd.
2. Tačni nazivi i nadležnosti gradskih sekretarijata (Odluka o gradskoj upravi).
3. Stambeni poslovi (registar stambenih zajednica, prinudni upravnik): Grad ili GO.
4. Drugostepeni organi po rešenjima gradskih inspekcija.
5. Nazivi ministarstava po aktuelnom Zakonu o ministarstvima.

## Dodavanje problema
Dodaj objekat u `problemi` sa `id`, `n`, `o`, `osnov`, `koraci` i `bagovi`. Svaki organ u `koraci` mora postojati u `cvorovi`.

## Deploy
Vidi `deploy/README.md` (Hetzner, nginx, GitHub Actions).

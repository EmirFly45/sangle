# Sangle · Gainage & posture (T1D)

PWA sans dépendance (HTML/CSS/JS). Toutes les données restent dans le `localStorage` du téléphone.

## Fichiers
- `index.html` : toute l'application (HTML, CSS et JS dans un seul fichier, qui s'ouvre même par double-clic)
- `manifest.webmanifest`, `icon.svg`, `icon-192.png`, `icon-512.png` : installation sur l'écran d'accueil
- `sw.js` : service worker (fonctionnement hors-ligne)

## Tester sur l'ordinateur
```
python -m http.server 8765 --bind 127.0.0.1
```
puis ouvrir http://127.0.0.1:8765

## Installer sur l'iPhone
Le service worker (hors-ligne) exige **HTTPS**. Hébergez le dossier sur un hébergement statique gratuit
(GitHub Pages, Netlify Drop, Cloudflare Pages…), ouvrez l'adresse dans **Safari**, puis
Partager → **Sur l'écran d'accueil**. Après la première ouverture, l'app fonctionne sans réseau.

L'hébergement ne sert que les fichiers de l'app : aucune donnée personnelle n'y est envoyée.

## Mettre à jour
Après modification des fichiers, changez `CACHE` dans `sw.js` (ex. `sangle-v4`) pour forcer la mise à jour.

## Sauvegarde
Onglet Suivi → Données & réglages → « Exporter une sauvegarde » (fichier JSON).
Supprimer les données de Safari efface l'historique : exportez de temps en temps.

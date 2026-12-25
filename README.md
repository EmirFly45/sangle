# Sangle · Gainage & posture (T1D)

PWA sans dépendance (HTML/CSS/JS). Toutes les données restent dans le `localStorage` du téléphone.

## Fichiers
- `index.html` : toute l'application (HTML, CSS et JS dans un seul fichier, qui s'ouvre même par double-clic)
- `manifest.webmanifest`, `icon.svg`, `icon-192.png`, `icon-512.png` : installation sur l'écran d'accueil
- `sw.js` : service worker (fonctionnement hors-ligne)
- `voice/` : les consignes enregistrées en voix française (une phrase par fichier MP3)
- `outils/` : scripts pour regénérer la voix si les consignes changent (`powershell -File outils\voix-generer.ps1`)

## Guidage vocal
Pendant une séance, une voix annonce chaque exercice, lit les consignes de posture, compte les répétitions et annonce les repos. Toute la séance est assemblée dans le téléphone en une seule piste audio : elle continue quand l'écran est verrouillé, et la pause est possible depuis l'écran verrouillé. Se désactive dans Suivi → Données & réglages.

**Avec ma musique / YouTube** (réglage activé par défaut) : la voix se mélange au son des autres apps sans les couper. Lancez d'abord la musique, puis la séance, et laissez l'app ouverte : le bouton « 🌙 Écran noir » garde l'écran allumé mais noir, touches bloquées (appui long 1 s pour revenir). Si la voix est coupée, elle reprend seule au retour dans l'app. Réglage désactivé : la voix continue écran verrouillé mais met la musique en pause.

## Effet sur ma glycémie
Onglet Suivi : compare la glycémie avant (checklist) et après (bilan) chaque séance, ainsi que pour le tapis et le rameur (onglet Salle travail). Classement par activité (médiane pour 10 min) et estimation par exercice après 8 séances complètes. Les mesures avec resucrage ou repas/bolus dans les 2 h sont exclues des moyennes. Observation uniquement : aucun conseil de dose.

## Effort, glycémie et forme
Onglet Suivi : relie la forme du jour (notée dans la checklist, ou pour le tapis et le rameur), l'effort ressenti de 1 à 10 (noté dans le bilan) et la variation de glycémie. Graphique des 8 dernières semaines, constats automatiques à partir de 3 activités par groupe (effort et glycémie, fatigue et glycémie, fatigue et effort ressenti, glycémie de départ, progression sur une même séance, variantes simples). Observation uniquement : aucun conseil de dose.

## Glycémie Dexcom et entraînements Apple Watch
Onglet Suivi : import local de la courbe du capteur (via un Raccourci iOS qui lit Apple Santé, ou un export CSV de Dexcom Clarity) et des entraînements de la montre (marche, vélo, course, rameur). L'app retrouve seule la glycémie avant, à la fin et 2 h après chaque activité, montre la courbe de 30 min avant à 2 h après, et signale une hypo (< 70 mg/dL) dans les 12 h. Les marches et sorties vélo sont ajoutées aux analyses. Dexcom écrit dans Apple Santé avec environ 3 h de retard. Les 4 derniers mois sont conservés, dans le téléphone uniquement.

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
La page est chargée depuis le réseau quand il est disponible (dernière version), et depuis le cache hors-ligne sinon. Changez `CACHE` dans `sw.js` si vous modifiez les icônes ou le manifeste.

## Sauvegarde
Onglet Suivi → Données & réglages → « Exporter une sauvegarde » (fichier JSON).
Supprimer les données de Safari efface l'historique : exportez de temps en temps.

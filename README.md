# Boring Notch Canopy

**Boring Notch Canopy transforme l'encoche de votre Mac en petit centre de
contrôle.** Passez la souris sur l'encoche, en haut de l'écran : elle s'agrandit
et affiche la musique en cours avec ses paroles, votre prochaine réunion, un
minuteur, l'historique du presse-papiers et d'autres outils. Au repos, elle
reste discrète et n'affiche que de petites informations utiles : heure, météo,
batterie des AirPods.

Par Edouard.

**[⬇︎ Télécharger la dernière version](../../releases/latest)**

---

## Sommaire

- [Ce que fait l'app](#ce-que-fait-lapp)
- [Configuration requise](#configuration-requise)
- [Installation, pas à pas](#installation-pas-à-pas)
- [Premier lancement : les autorisations](#premier-lancement--les-autorisations)
- [Utilisation au quotidien](#utilisation-au-quotidien)
- [Mises à jour](#mises-à-jour)
- [Vos données](#vos-données)
- [Désinstaller](#désinstaller)
- [Questions fréquentes](#questions-fréquentes)

---

## Ce que fait l'app

### 🎵 Musique

- **Lecture en cours** pour Apple Music, Spotify, YouTube Music et la plupart
  des lecteurs : pochette, titre, commandes (lecture, suivant, aléatoire,
  répétition, volume) et bouton « J'aime ».
- **Paroles synchronisées**, affichées au rythme du chant, au choix ligne par
  ligne, en karaoké, mot à mot ou mot en grand.
- **Paroles sur l'écran verrouillé**, sous l'heure, avec une animation façon
  Apple Music. Leur hauteur se règle.
- **Visualiseur** qui suit vraiment le son de la musique.
- **Journal d'écoute** : le bilan de vos 7 derniers jours (temps d'écoute,
  artistes et titres préférés), gardé uniquement sur votre Mac.

### 📅 Réunions et calendrier

- **Prochaine réunion** avec un bouton « Rejoindre » pour Google Meet, Zoom,
  Microsoft Teams, Webex, FaceTime, Whereby, Jitsi et GoTo Meeting.
- **Rappel dans l'encoche** quelques minutes avant le début.
- Calendrier et rappels du jour, à activer dans les réglages.

### 🧰 Outils (onglet Outils)

- **Minuteur et Pomodoro** (25 min de travail, 5 min de pause), avec le temps
  restant affiché dans l'encoche fermée. Une option arrête la musique après un
  délai choisi.
- **Sortie audio en un clic** : passer des haut-parleurs aux AirPods ou à un
  écran sans ouvrir les réglages.
- **Micro et caméra** : un témoin s'affiche quand ils sont utilisés, et un
  raccourci clavier peut couper le micro.

### 📋 Presse-papiers (onglet Presse-papiers)

Les 20 derniers éléments copiés (textes, images, fichiers), à recopier d'un
clic. L'historique reste en mémoire et disparaît quand l'app se ferme.

### 🗂️ Étagère

Déposez des fichiers sur l'encoche pour les garder sous la main, puis
partagez-les (AirDrop, Messages, Mail…) ou faites-les glisser ailleurs.

### ✨ Et aussi

- Météo, heure et batterie des AirPods dans l'encoche fermée. Un clic ouvre
  l'app correspondante.
- Indicateurs de volume et de luminosité redessinés, à la place de ceux de macOS
  (option).
- Gestes au trackpad pour ouvrir ou fermer l'encoche et changer de morceau.
- Fonctionne aussi sur un Mac **sans encoche** : l'app en dessine une en haut de
  l'écran.

---

## Configuration requise

- Un **Mac avec puce Apple** (M1 ou plus récent).
- **macOS 14 Sonoma** ou plus récent.

L'app ne fonctionne pas sur les Mac à processeur Intel.

---

## Installation, pas à pas

1. **Téléchargez le fichier `.dmg`** de la [dernière version](../../releases/latest) :
   section « Assets », fichier `Boring-Notch-Canopy-….dmg`.
2. **Ouvrez-le** d'un double-clic. Une fenêtre montre l'app et un raccourci vers
   le dossier Applications.
3. **Faites glisser l'app sur le dossier Applications.** Vous pouvez ensuite
   éjecter le DMG et le supprimer.
4. **Ouvrez l'app** depuis le dossier Applications, ou avec Spotlight en tapant
   « Boring Notch ».

### La première ouverture est bloquée : c'est normal

macOS affiche un message du type *« Boring Notch » n'a pas pu être ouvert car
Apple ne peut pas vérifier qu'il ne contient pas de logiciel malveillant.*

L'app est signée par son auteur, mais elle n'est ni distribuée par l'App Store
ni validée par Apple : macOS demande donc votre accord une fois.

1. Cliquez sur **Terminé** (ou OK) pour fermer le message.
2. Ouvrez **Réglages Système → Confidentialité et sécurité**.
3. Descendez jusqu'à la section **Sécurité**. Une ligne indique que « Boring
   Notch » a été bloqué : cliquez sur **Ouvrir quand même**.
4. Confirmez avec votre mot de passe ou Touch ID, puis cliquez encore sur
   **Ouvrir**.

C'est à faire **une seule fois**. Les mises à jour suivantes s'installent sans
ce blocage.

---

## Premier lancement : les autorisations

Chaque fonction demande son autorisation la première fois qu'elle en a besoin.
Vous pouvez refuser : seule la fonction concernée sera indisponible.

| Fonction | Autorisation demandée |
|---|---|
| Réunions, calendrier | Calendriers (et Rappels pour les rappels) |
| Batterie des AirPods | Bluetooth |
| Météo de votre position | Service de localisation (ou indiquez une ville dans les réglages) |
| Commandes de musique, bouton « J'aime » | Contrôle de Musique ou de Spotify (Automatisation) |
| Visualiseur qui suit le son | Enregistrement audio du système |
| Historique du presse-papiers | Lecture du presse-papiers : choisissez **« Toujours autoriser »** |
| Indicateurs de volume et de luminosité | Accessibilité (seulement si vous activez l'option) |

Pour revenir sur un choix : **Réglages Système → Confidentialité et sécurité**,
puis la rubrique concernée. Pour le presse-papiers, l'onglet Presse-papiers de
l'app a un bouton qui ouvre directement le bon réglage.

---

## Utilisation au quotidien

- **Ouvrir l'encoche** : passez la souris dessus, ou appuyez sur **⇧⌘I**.
- **Changer d'onglet** : les icônes en haut de l'encoche ouverte (accueil,
  étagère, outils, presse-papiers).
- **Réglages de l'app** : l'icône ⚙︎ dans l'encoche ouverte, ou l'icône ✦ de la
  barre des menus → **Paramètres**.
- **Raccourcis clavier** : Paramètres → **Raccourcis**. Tous sont modifiables, y
  compris celui qui coupe le micro (aucun par défaut).
- **Quitter ou redémarrer l'app** : icône ✦ de la barre des menus → **Quitter**
  ou **Redémarrer Boring Notch**.
- **Lancer l'app à l'ouverture de session** : Paramètres → **Général** →
  « Ouvrir à l'ouverture de session ».

Tout se personnalise dans les Paramètres : ce que montre l'encoche fermée, le
style des paroles, leur hauteur sur l'écran verrouillé, les onglets affichés,
etc.

---

## Mises à jour

L'app vérifie **une fois par jour** si une nouvelle version existe. Si c'est le
cas, une fenêtre la présente avec la liste des nouveautés, et l'installation se
fait en un clic.

- **Vérifier tout de suite** : Paramètres → **À propos** → **Vérifier les mises
  à jour…**, en haut à droite.
- Les deux interrupteurs de la page **À propos** règlent la vérification et le
  téléchargement automatiques.
- Chaque mise à jour est signée : l'app n'installe que celles qui viennent de
  son auteur.

L'historique des versions est dans [Releases](../../releases).

---

## Vos données

- **Pas de compte, pas de publicité, pas de mesure d'audience.**
- Tout reste sur votre Mac : réglages, journal d'écoute, historique du
  presse-papiers (en mémoire seulement), fichiers de l'étagère.
- L'app ne se connecte qu'à trois services :
  - **LRCLIB** (lrclib.net), pour les paroles, à partir du titre et de l'artiste
    du morceau ;
  - **Open-Meteo** (open-meteo.com), pour la météo, à partir de votre position
    approximative ou de la ville choisie ;
  - **GitHub** (ce dépôt), pour vérifier les mises à jour.

---

## Désinstaller

1. Icône ✦ de la barre des menus → **Quitter**.
2. Faites glisser **Boring Notch** du dossier Applications à la Corbeille.
3. Pour effacer aussi les réglages et le journal d'écoute, supprimez le dossier
   `~/Library/Containers/theboringteam.boringnotch`. Dans le Finder : menu
   **Aller → Aller au dossier…**, collez ce chemin, puis mettez le dossier à la
   Corbeille.

---

## Questions fréquentes

**L'encoche ne s'ouvre pas quand je passe la souris dessus.**
Vérifiez que l'app est lancée : l'icône ✦ doit être dans la barre des menus.
Sinon, ouvrez-la depuis le dossier Applications. Essayez aussi **⇧⌘I**.

**Mon Mac n'a pas d'encoche.**
L'app en dessine une en haut de l'écran principal. Sa hauteur se règle dans
Paramètres → Général.

**Les paroles ne s'affichent pas pour une chanson.**
Elles viennent d'une base communautaire, LRCLIB : certaines chansons n'y sont
pas, ou pas en version synchronisée.

**L'historique du presse-papiers reste vide.**
macOS doit autoriser l'app à lire le presse-papiers à chaque copie : choisissez
« Toujours autoriser ». Le bouton de l'onglet Presse-papiers ouvre le bon
réglage.

**Le bouton « Rejoindre » n'apparaît pas pour ma réunion.**
Le lien de la visio doit figurer dans l'événement (champ URL, lieu ou notes), et
l'app doit avoir accès à vos calendriers.

**macOS me redemande « Ouvrir quand même ».**
Cela n'arrive pas avec une mise à jour installée par l'app. Si vous avez
remplacé l'app à la main par un nouveau DMG, refaites simplement la manipulation
de la première ouverture.

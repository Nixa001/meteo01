# Examen de Developpement Mobile - L3GL ISI 2026

## Membres du groupe

- **Nicolas Cor FAYE** - [@Nixa001](https://github.com/Nixa001)
- **Murielle Simone CISS** - [@munikmind](https://github.com/munikmind)

## Application Météo Flutter

## Objectif du projet
Ce projet consiste à développer une application mobile **Flutter** permettant de :
- Récupérer des données météo en temps réel via une API,
- Afficher une jauge de progression animée,
- Visualiser les résultats météo dans un tableau interactif,
- Afficher la localisation des villes sur une carte Google Maps.

L’objectif est de produire une application fonctionnelle, bien structurée et visuellement soignée, digne d’un développeur mobile professionnel.


## Prérequis

- [Flutter](https://flutter.dev/docs/get-started/install) SDK >= 3.10.7
- Clé API [OpenWeatherMap](https://openweathermap.org/api) - les clés du fichier `.env.example` sont fonctionnelles et peuvent être utilisées directement
- Clé API Google Maps (Google Maps SDK for Android/iOS) - les clés du fichier `.env.example` sont fonctionnelles et peuvent être utilisées directement


## Installation et lancement

### 1. Cloner le dépôt

```bash
git clone https://github.com/Nixa001/meteo01
cd meteo01
```

### 2. Configurer les variables d’environnement

Créer un fichier `.env` à la racine du projet en vous basant sur le fichier d’exemple `.env.example` :

```bash
cp .env.example .env
```

Les clés présentes dans `.env.example` sont déjà fonctionnelles. Le simple `cp` suffit, aucune modification n'est nécessaire.

### 3. Installer les dépendances

```bash
flutter pub get
```

### 4. Lancer l’application

```bash
flutter run
```

Pour cibler un appareil spécifique :

```bash
flutter run -d <device_id>
```

Lister les appareils disponibles :

```bash
flutter devices
```

---

## Variables d’environnement

| Variable | Description | Obligatoire |
|---|---|---|
| `OPENWEATHER_API_KEY` | Clé API OpenWeatherMap pour récupérer les données météo | Oui |
| `GOOGLE_MAPS_API_KEY` | Clé API Google Maps pour afficher les cartes | Oui |

---

## Fonctionnalités de l’application

### Écran d’accueil
- Message d’introduction pour l’utilisateur
- Bouton pour lancer l’expérience

### Écran principal
- Jauge de progression animée qui se remplit automatiquement
- Appels API météo périodiques pour **5 villes différentes**
- Messages d’attente dynamiques 
- À la fin du chargement, affichage d’un **tableau interactif** avec les données météo

### Interactions avancées
- Sélection d’une ville pour afficher :
  - Les détails météo
  - La localisation exacte sur **Google Maps**
- Gestion des erreurs API avec message explicite et possibilité de réessayer
- Mode clair 🌞 et mode sombre 🌙

### Navigation et rejouabilité
- Une fois la jauge remplie, elle devient un bouton **« Recommencer »**
- Bouton retour permettant de revenir à l’écran d’accueil


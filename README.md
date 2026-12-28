# E-Shop Flutter — Application E-Commerce

Application mobile et web E-Commerce développée avec **Flutter**, **Firebase** et **Provider**.

## Fonctionnalités

- Authentification utilisateur (inscription, connexion, déconnexion) avec Firebase Authentication
- Catalogue de produits synchronisé en temps réel avec Cloud Firestore
- Filtrage dynamique par catégories (sans doublons, insensible à la casse)
- Barre de recherche instantanée
- Gestion du panier avec Provider (ajout, mise à jour, suppression)
- Interface moderne et responsive (Web et Mobile)

## Technologies utilisées

- **Framework :** Flutter / Dart
- **Backend & Base de données :** Firebase Auth, Cloud Firestore
- **Gestion d'état :** Provider
- **Contrôle de version :** Git & GitHub

## Structure du projet

```text
lib/
├── core/
├── models/
├── providers/
├── screens/
│   ├── auth/
│   └── client/
├── widgets/
├── firebase_options.dart
└── main.dart

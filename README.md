# 🛍️ Flutter E-Commerce App (Firebase)

Application mobile **E-commerce complète** développée avec **Flutter**, **Dart**, **Provider**, **Firebase Authentication** et **Cloud Firestore**.

## ✨ Fonctionnalités

### 👤 Authentification & Profil
- Inscription, connexion et déconnexion avec Firebase Auth.
- Gestion du profil utilisateur et redirection automatique selon le rôle (`client` ou `admin`).

### 🛒 Espace Client
- **Catalogue dynamique** en temps réel (Firestore `StreamBuilder`).
- **Recherche** de produits par nom et **filtrage par catégorie**.
- **Fiche produit** détaillée avec gestion du stock.
- **Panier intelligent** (`Provider`) : ajout, suppression, incrémentation/décrémentation des quantités et calcul automatique du total.
- **Commandes** : validation de commande et historique complet avec suivi du statut (`en_attente`, `confirmee`, `livree`).

### 🛠️ Espace Administrateur
- Tableau de bord d'administration dédié.
- **CRUD Catégories** : ajout, modification et suppression.
- **CRUD Produits** : ajout, modification, suppression, prix, stock et catégorie.
- **Gestion des commandes** : visualisation de toutes les commandes et mise à jour des statuts.

## 🏗️ Architecture du projet

```text
lib/
├── main.dart
├── core/
│   ├── constants/        # Thème Material 3, couleurs
│   └── utils/            # Formatage de prix, validateurs
├── models/               # user_model, category_model, product_model, cart_item, order_model
├── services/             # auth_service, firestore_service
├── providers/            # auth_provider, cart_provider
├── screens/
│   ├── auth/             # login_screen, register_screen, profile_screen
│   ├── client/           # home_screen, product_detail_screen, cart_screen, orders_screen
│   └── admin/            # admin_dashboard, manage_categories, manage_products, manage_orders
└── widgets/              # product_card, custom_text_field
```

## 🚀 Installation & Lancement

1. **Cloner le dépôt**
   ```bash
   git clone <URL_DE_VOTRE_REPO>
   cd flutter_ecommerce_app
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer Firebase**
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   *(Cela générera le fichier `lib/firebase_options.dart` lié à votre projet Firebase.)*

4. **Déployer les règles Firestore**
   Copiez le contenu de `firestore.rules` dans l'onglet *Firestore Database > Rules* de votre console Firebase.

5. **Lancer l'application**
   ```bash
   flutter run
   ```

## 🔐 Comptes de test (à créer dans votre Firebase)
- **Client** : inscrivez-vous directement depuis l'application (`role: "client"` par défaut).
- **Admin** : inscrivez-vous, puis modifiez manuellement le champ `role` en `"admin"` dans la collection `users` de Firestore.

## 📅 Planning de réalisation (3 semaines)
- **Semaine 1** : Initialisation Flutter, GitHub, maquettes UI & Firebase Auth.
- **Semaine 2** : Intégration Firestore, gestion des catégories, produits & catalogue dynamique.
- **Semaine 3** : Gestion du panier, commandes, panel Admin, règles de sécurité & tests finaux.

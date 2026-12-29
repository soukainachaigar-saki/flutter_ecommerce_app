import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> ajouterPlusDeProduits() async {
  final db = FirebaseFirestore.instance;

  final oldProducts = await db.collection('products').get();
  for (final doc in oldProducts.docs) {
    await doc.reference.delete();
  }
  final oldCategories = await db.collection('categories').get();
  for (final doc in oldCategories.docs) {
    await doc.reference.delete();
  }

  final categories = [
    {
      'name': 'Électronique',
      'imageUrl': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
    },
    {
      'name': 'Chaussures',
      'imageUrl': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600',
    },
    {
      'name': 'Accessoires',
      'imageUrl': 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=600',
    },
    {
      'name': 'Beauté',
      'imageUrl': 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600',
    },
    {
      'name': 'Vêtements',
      'imageUrl': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600',
    },
    {
      'name': 'Maison',
      'imageUrl': 'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=600',
    },
  ];

  final produits = [
    {
      'name': 'Casque Audio Sans Fil',
      'description': 'Son haute fidélité avec réduction de bruit active.',
      'price': 899,
      'stock': 15,
      'category': 'Électronique',
      'imageUrl': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
    },
    {
      'name': 'Souris Sans Fil Ergonomique',
      'description': 'Souris silencieuse haute précision avec batterie rechargeable.',
      'price': 280,
      'stock': 25,
      'category': 'Électronique',
      'imageUrl': 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600',
    },
    {
      'name': 'Écouteurs Bluetooth Pro',
      'description': 'Boîtier de charge rapide, son clair et basses profondes.',
      'price': 490,
      'stock': 30,
      'category': 'Électronique',
      'imageUrl': 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600',
    },
    {
      'name': 'Enceinte Portable Mini',
      'description': 'Enceinte Bluetooth étanche avec 12h d’autonomie.',
      'price': 340,
      'stock': 18,
      'category': 'Électronique',
      'imageUrl': 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=600',
    },
    {
      'name': 'Sneakers Marron Classic',
      'description': 'Baskets tendance en daim marron et semelle blanche confortable.',
      'price': 580,
      'stock': 20,
      'category': 'Chaussures',
      'imageUrl': 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=600',
    },
    {
      'name': 'Baskets Street Classic',
      'description': 'Design urbain intemporel bordeaux et blanc.',
      'price': 690,
      'stock': 14,
      'category': 'Chaussures',
      'imageUrl': 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=600',
    },
    {
      'name': 'Baskets Urban Run',
      'description': 'Chaussures de sport rouges légères et respirantes.',
      'price': 650,
      'stock': 16,
      'category': 'Chaussures',
      'imageUrl': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600',
    },
    {
      'name': 'Bottines Cuir Marron',
      'description': 'Bottines élégantes en cuir véritable pour l’automne et l’hiver.',
      'price': 950,
      'stock': 8,
      'category': 'Chaussures',
      'imageUrl': 'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600',
    },
    {
      'name': 'Lunettes de Soleil Classic',
      'description': 'Monture noire légère avec verres polarisés UV400.',
      'price': 290,
      'stock': 22,
      'category': 'Accessoires',
      'imageUrl': 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=600',
    },
    {
      'name': 'Portefeuille en Cuir',
      'description': 'Format slim avec protection RFID et 8 emplacements cartes.',
      'price': 220,
      'stock': 40,
      'category': 'Accessoires',
      'imageUrl': 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600',
    },
    {
      'name': 'Montre Classique Cuir',
      'description': 'Cadran minimaliste étanche avec bracelet en cuir véritable.',
      'price': 780,
      'stock': 12,
      'category': 'Accessoires',
      'imageUrl': 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=600',
    },
    {
      'name': 'Sérum Visage Vitamine C',
      'description': 'Éclat instantané et hydratation profonde pour tous types de peau.',
      'price': 310,
      'stock': 20,
      'category': 'Beauté',
      'imageUrl': 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600',
    },
    {
      'name': 'Palette Maquillage Nude',
      'description': '12 teintes naturelles mates et irisées longue tenue.',
      'price': 380,
      'stock': 15,
      'category': 'Beauté',
      'imageUrl': 'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=600',
    },
    {
      'name': 'T-Shirt Coton Premium',
      'description': 'Coupe moderne 100% coton bio doux et respirant.',
      'price': 180,
      'stock': 50,
      'category': 'Vêtements',
      'imageUrl': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600',
    },
    {
      'name': 'Veste Jean Vintage',
      'description': 'Veste en denim épais à coupe droite, facile à associer.',
      'price': 450,
      'stock': 11,
      'category': 'Vêtements',
      'imageUrl': 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=600',
    },
    {
      'name': 'Lampe de Bureau Moderne',
      'description': 'Éclairage LED réglable avec bras orientable en métal noir.',
      'price': 320,
      'stock': 17,
      'category': 'Maison',
      'imageUrl': 'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=600',
    },
    {
      'name': 'Tasse Céramique Artisanale',
      'description': 'Mug minimaliste en céramique mate de 350ml.',
      'price': 110,
      'stock': 35,
      'category': 'Maison',
      'imageUrl': 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=600',
    },
  ];

  for (final cat in categories) {
    await db.collection('categories').add(cat);
  }
  for (final prod in produits) {
    await db.collection('products').add(prod);
  }
}
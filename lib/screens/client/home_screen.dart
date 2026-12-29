import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/product_card.dart';
import '../auth/profile_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Tout';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;
    final cartCount = context.watch<CartProvider>().itemList.fold<int>(
      0,
          (sum, item) => sum + item.quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'E-Shop Flutter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Mes commandes',
            icon: const Icon(Icons.receipt_long_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrdersScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Mon panier',
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Mon profil',
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // 1. Barre de recherche
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un produit...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 2. Filtres par catégories (SANS DOUBLONS)
          SizedBox(
            height: 48,
            child: StreamBuilder<QuerySnapshot>(
              stream: db.collection('categories').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox.shrink();
                }

                final Map<String, String> uniqueMap = {};
                for (final doc in snapshot.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  final name = (data['name'] ?? '').toString().trim();
                  if (name.isNotEmpty) {
                    uniqueMap.putIfAbsent(name.toLowerCase(), () => name);
                  }
                }

                final categories = ['Tout', ...uniqueMap.values];

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final catName = categories[index];
                    final isSelected =
                        _selectedCategory.trim().toLowerCase() ==
                            catName.trim().toLowerCase();

                    return ChoiceChip(
                      label: Text(catName),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          _selectedCategory = catName;
                        });
                      },
                      selectedColor: const Color(0xFF1E3A8A),
                      backgroundColor: Colors.grey.shade100,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      shape: const StadiumBorder(side: BorderSide.none),
                      showCheckmark: false,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                    );
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // 3. Grille des produits filtrés
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: db.collection('products').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Erreur : ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('Aucun produit disponible.'));
                }

                final filteredDocs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final docCategory =
                  (data['category'] ?? data['categoryName'] ?? '')
                      .toString()
                      .trim()
                      .toLowerCase();
                  final docName =
                  (data['name'] ?? '').toString().trim().toLowerCase();

                  final matchesCategory = _selectedCategory == 'Tout' ||
                      docCategory == _selectedCategory.trim().toLowerCase();

                  final matchesSearch =
                      _searchQuery.isEmpty || docName.contains(_searchQuery);

                  return matchesCategory && matchesSearch;
                }).toList();

                if (filteredDocs.isEmpty) {
                  return const Center(
                    child: Text(
                      'Aucun produit ne correspond à votre recherche.',
                    ),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate:
                  const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 260,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: filteredDocs.length,
                  itemBuilder: (context, index) {
                    final doc = filteredDocs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final product = ProductModel.fromMap(data, doc.id);

                    return ProductCard(
                      product: product,
                      onAddToCart: () {
                        context.read<CartProvider>().addItem(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} ajouté au panier'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      onTap: () {
                        // Navigation vers le détail produit
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

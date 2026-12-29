import 'package:flutter/material.dart';
import 'manage_categories.dart';
import 'manage_products.dart';
import 'manage_orders.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Espace Administrateur')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _AdminTile(
            icon: Icons.category_outlined,
            title: 'Gerer les categories',
            subtitle: 'Ajouter, modifier ou supprimer des categories',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageCategoriesScreen())),
          ),
          const SizedBox(height: 12),
          _AdminTile(
            icon: Icons.inventory_2_outlined,
            title: 'Gerer les produits',
            subtitle: 'Catalogue, prix, stock et descriptions',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
          ),
          const SizedBox(height: 12),
          _AdminTile(
            icon: Icons.local_shipping_outlined,
            title: 'Gerer les commandes',
            subtitle: 'Consulter et mettre a jour les statuts',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageOrdersScreen())),
          ),
        ],
      ),
    );
  }
}

class _AdminTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AdminTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

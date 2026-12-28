import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../services/firestore_service.dart';

class ManageCategoriesScreen extends StatelessWidget {
  const ManageCategoriesScreen({super.key});

  void _showCategoryDialog(BuildContext context, FirestoreService db, {CategoryModel? category}) {
    final nameCtrl = TextEditingController(text: category?.name ?? '');
    final imgCtrl = TextEditingController(text: category?.imageUrl ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(category == null ? 'Nouvelle categorie' : 'Modifier categorie'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Nom')),
            const SizedBox(height: 12),
            TextField(controller: imgCtrl, decoration: const InputDecoration(labelText: 'URL image (optionnel)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              if (category == null) {
                await db.addCategory(CategoryModel(id: '', name: nameCtrl.text.trim(), imageUrl: imgCtrl.text.trim()));
              } else {
                await db.updateCategory(CategoryModel(id: category.id, name: nameCtrl.text.trim(), imageUrl: imgCtrl.text.trim()));
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = FirestoreService();
    return Scaffold(
      appBar: AppBar(title: const Text('Gestion Categories')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCategoryDialog(context, db),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<CategoryModel>>(
        stream: db.getCategories(),
        builder: (context, snapshot) {
          final cats = snapshot.data ?? [];
          if (cats.isEmpty) return const Center(child: Text('Aucune categorie.'));
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cats.length,
            itemBuilder: (context, i) {
              final c = cats[i];
              return Card(
                child: ListTile(
                  title: Text(c.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit), onPressed: () => _showCategoryDialog(context, db, category: c)),
                      IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => db.deleteCategory(c.id)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../models/order_model.dart';
import '../../services/firestore_service.dart';
import '../../core/utils/formatters.dart';

class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = FirestoreService();
    const statuses = ['en_attente', 'confirmee', 'livree'];

    return Scaffold(
      appBar: AppBar(title: const Text('Gestion Commandes')),
      body: StreamBuilder<List<OrderModel>>(
        stream: db.getAllOrders(),
        builder: (context, snapshot) {
          final orders = snapshot.data ?? [];
          if (orders.isEmpty) return const Center(child: Text('Aucune commande.'));
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, i) {
              final order = orders[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text('${Formatters.price(order.totalAmount)} (${order.items.length} art.)'),
                  subtitle: Text(Formatters.date(order.createdAt)),
                  trailing: DropdownButton<String>(
                    value: statuses.contains(order.status) ? order.status : 'en_attente',
                    items: statuses
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        db.updateOrderStatus(order.id, value);
                      }
                    },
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

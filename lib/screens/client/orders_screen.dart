import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/order_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/firestore_service.dart';
import '../../core/utils/formatters.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AuthProvider>().user?.uid ?? '';
    final db = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes Commandes')),
      body: StreamBuilder<List<OrderModel>>(
        stream: db.getUserOrders(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final orders = snapshot.data ?? [];
          if (orders.isEmpty) {
            return const Center(child: Text('Aucune commande pour le moment.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, i) {
              final order = orders[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text('Commande • ${Formatters.price(order.totalAmount)}'),
                  subtitle: Text('${Formatters.date(order.createdAt)} • ${order.items.length} article(s)'),
                  trailing: Chip(label: Text(order.status)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'order.dart';

class BookingStatusPage extends StatelessWidget {
  final List<Order> orders;
  const BookingStatusPage({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Status")),
      body: orders.isEmpty
          ? const Center(child: Text("No orders yet"))
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (_, index) {
          final order = orders[index];
          return Card(
            child: ListTile(
              title: Text(order.service),
              subtitle: Text(
                  "Price: \$${order.price}\nLat: ${order.latitude}, Lng: ${order.longitude}"),
            ),
          );
        },
      ),
    );
  }
}

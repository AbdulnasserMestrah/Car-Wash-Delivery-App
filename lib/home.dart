import 'package:flutter/material.dart';
import 'booking.dart';
import 'order.dart';
import 'booking_status.dart';

class HomePage extends StatefulWidget {
  const HomePage ({Key? key}) : super (key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List <Order> orders = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Car Wash Delivery"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: const ListTile(
                leading: Icon(Icons.car_repair, size: 45),
                title: Text("Welcome!", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Book a car wash delivered to your home."),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: orders.isEmpty ? null : () {
                Navigator.push(context, MaterialPageRoute(
                      builder: (_) => BookingStatusPage(orders: orders)),
                );
              },
              icon : const Icon(Icons.info_outline),
              label : const Text("Track Orders"),
              style : ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: [
                  serviceTile("External Wash", "Outside Quick Wash", 15, 5),
                  serviceTile("Internal Wash", "Inside Quick Wash", 15, 5),
                  serviceTile("Full Wash", "Inside + Outside Full Wash", 25, 8),
                  serviceTile("Sanitizing", "Full Washing with Sanitizing", 35, 15),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget serviceTile(String title, String subtitle, int time, int price) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.local_car_wash),
        title: Text(title),
        subtitle: Text("$subtitle · ${time}m"),
        trailing: Text("\$$price"),
        onTap: () async {
          final location = await Navigator.push(context, MaterialPageRoute(
              builder: (_) => BookingPage(serviceName: title, price: price.toDouble()),
            ),
          );
          if (location != null) {
            setState(() {
              orders.add(Order(
                  service: title,
                  price: price.toDouble(),
                  latitude: location['lat'],
                  longitude: location['lng']));
            });
          }
        },
      ),
    );
  }
}

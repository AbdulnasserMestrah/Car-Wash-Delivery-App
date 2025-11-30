import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class BookingPage extends StatefulWidget {
  final String serviceName;
  final double price;

  const BookingPage({super.key, required this.serviceName, required this.price});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  double? latitude;
  double? longitude;

  Future<void> getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("GPS is off")));
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Permission Denied")));
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      latitude = position.latitude;
      longitude = position.longitude;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Page")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Service: ${widget.serviceName}", style: const TextStyle(fontSize: 18)),
            Text("Price: \$${widget.price}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: getLocation,
              icon: const Icon(Icons.location_on),
              label: const Text("Select Current Location"),
            ),
            const SizedBox(height: 20),
            latitude == null || longitude == null ?
            const Text("Location not selected")
            : Text("Selected: $latitude, $longitude"),
            const Spacer(),

            ElevatedButton(
              onPressed: latitude == null || longitude == null ? null : () {
                Navigator.pop(context, {'lat': latitude!, 'lng': longitude!});
              },
              child: const Text("Confirm Booking"),
            )
          ],
        ),
      ),
    );
  }
}

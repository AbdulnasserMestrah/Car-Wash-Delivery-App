class Order {
  final String service;
  final double price;
  final double latitude;
  final double longitude;

  const Order({
    required this.service, required this.price,
    required this.latitude, required this.longitude,
  });
}

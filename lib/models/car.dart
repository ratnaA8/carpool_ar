class Car {
  final String id;
  final String title;
  final String brand;
  final String fuel;
  final String transmission;
  final int year;
  final int kmDriven;
  final int price;
  final String city;
  final double rating;
  final String imageUrl;
  final String arModelUrl;

  Car({
    required this.id,
    required this.title,
    required this.brand,
    required this.fuel,
    required this.transmission,
    required this.year,
    required this.kmDriven,
    required this.price,
    required this.city,
    required this.rating,
    required this.imageUrl,
    required this.arModelUrl,
  });

  factory Car.fromJson(Map<String, dynamic> json) => Car(
        id: json['id'],
        title: json['title'],
        brand: json['brand'],
        fuel: json['fuel'],
        transmission: json['transmission'],
        year: json['year'],
        kmDriven: json['kmDriven'],
        price: json['price'],
        city: json['city'],
        rating: (json['rating'] as num).toDouble(),
        imageUrl: json['imageUrl'],
        arModelUrl: json['arModelUrl'] ?? '',
      );
}
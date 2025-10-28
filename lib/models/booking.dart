import 'car.dart';
import 'user.dart';

class Booking {
  final String id;
  final User user;
  final Car car;
  final String pickupLocation;
  final String dropLocation;
  final DateTime pickupTime;
  final double distanceKm;
  final double totalPrice;
  final String status; // pending, confirmed, paid, cancelled

  Booking({
    required this.id,
    required this.user,
    required this.car,
    required this.pickupLocation,
    required this.dropLocation,
    required this.pickupTime,
    required this.distanceKm,
    required this.totalPrice,
    required this.status,
  });

  factory Booking.fromJson(Map<String, dynamic> j) => Booking(
    id: j['id'],
    user: User.demo(),
    car: Car.fromJson(j['car']),
    pickupLocation: j['pickupLocation'],
    dropLocation: j['dropLocation'],
    pickupTime: DateTime.parse(j['pickupTime']),
    distanceKm: (j['distanceKm'] as num).toDouble(),
    totalPrice: (j['totalPrice'] as num).toDouble(),
    status: j['status'],
  );
}
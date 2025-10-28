import 'booking.dart';
import 'user.dart';

class Payment {
  final String id;
  final User user;
  final Booking booking;
  final double amount;
  final String method; // UPI/Card/Cash
  final String transactionId;
  final String status; // success/failed/pending

  Payment({
    required this.id,
    required this.user,
    required this.booking,
    required this.amount,
    required this.method,
    required this.transactionId,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> j) => Payment(
    id: j['id'],
    user: User.demo(),
    booking: Booking.fromJson(j['booking']),
    amount: (j['amount'] as num).toDouble(),
    method: j['method'],
    transactionId: j['transactionId'],
    status: j['status'],
  );
}
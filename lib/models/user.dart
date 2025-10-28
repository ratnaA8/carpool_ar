class User {
  final String id;
  final String name;
  final String email;
  final String mobile;

  User({required this.id, required this.name, required this.email, required this.mobile});

  factory User.demo() => User(id: 'demo', name: 'Demo User', email: 'demo@carpool.app', mobile: '9999999999');
}
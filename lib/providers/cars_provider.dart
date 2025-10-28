import 'package:flutter/foundation.dart';
import '../models/car.dart';
import '../services/demo_data_service.dart';

class CarsProvider extends ChangeNotifier {
  List<Car> _cars = [];
  final List<String> _favorites = [];
  String _city = 'All';
  String _fuel = 'All';
  String _tx = 'All';

  List<Car> get cars => _filtered();
  List<String> get favorites => _favorites;
  String get city => _city;
  String get fuel => _fuel;
  String get tx => _tx;

  Future<void> loadCars() async {
    final list = await DemoDataService.loadCarsJson();
    _cars = list.map((e) => Car.fromJson(e)).toList();
    notifyListeners();
  }

  void toggleFavorite(String id) {
    _favorites.contains(id) ? _favorites.remove(id) : _favorites.add(id);
    notifyListeners();
  }

  void setCity(String v) {
    _city = v;
    notifyListeners();
  }

  void setFuel(String v) {
    _fuel = v;
    notifyListeners();
  }

  void setTransmission(String v) {
    _tx = v;
    notifyListeners();
  }

  List<Car> _filtered() => _cars.where((c) {
    final byCity = _city == 'All' || c.city == _city;
    final byFuel = _fuel == 'All' || c.fuel == _fuel;
    final byTx = _tx == 'All' || c.transmission == _tx;
    return byCity && byFuel && byTx;
  }).toList();

  Car? byId(String id) => _cars.firstWhere((c) => c.id == id, orElse: () => _cars.first);
}
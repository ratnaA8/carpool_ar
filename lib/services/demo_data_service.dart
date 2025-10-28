import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class DemoDataService {
  static Future<List<dynamic>> loadCarsJson() async {
    final raw = await rootBundle.loadString('assets/data/cars.json');
    final data = jsonDecode(raw);
    return data['cars'] as List<dynamic>;
  }
}
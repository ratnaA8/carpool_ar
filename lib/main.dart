import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'providers/cars_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

import 'screens/booking_form_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/booking_history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/filters_screen.dart';


void main() => runApp(const CarpoolApp());

class CarpoolApp extends StatelessWidget {
  const CarpoolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => CarsProvider()..loadCars()),
      ],
      child: MaterialApp(
        title: 'Carpool AR',
        theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)),
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/home': (_) => const HomeScreen(),
          '/bookingForm': (_) => const BookingFormScreen(),
          '/payment': (_) => const PaymentScreen(),
          '/confirmation': (_) => const BookingConfirmationScreen(),
          '/history': (_) => const BookingHistoryScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/filters': (_) => const FiltersScreen(),
        },
       
      ),
    );
  }
}
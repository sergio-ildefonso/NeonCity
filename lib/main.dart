import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'components/inventory_provider.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const NeonCityApp());
}

class NeonCityApp extends StatelessWidget {
  const NeonCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => InventoryProvider(),
      child: MaterialApp(
        title: 'Neon City',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF7C4DFF),
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

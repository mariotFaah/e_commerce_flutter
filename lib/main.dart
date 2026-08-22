import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/home_screen.dart';

void main() => runApp(const ProviderScope(child: MaisonModerneApp()));

class MaisonModerneApp extends StatelessWidget {
  const MaisonModerneApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Maison Moderne',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F2EC),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF26302E)),
          fontFamily: 'Arial',
        ),
        home: const HomeScreen(),
      );
}

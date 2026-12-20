import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/kue_provider.dart';
import 'screens/katalog_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KueKuApp());
}

class KueKuApp extends StatelessWidget {
  const KueKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => KueProvider(),
      child: MaterialApp(
        title: 'KueKu Jambi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD97706)),
          useMaterial3: true,
        ),
        home: const KatalogScreen(),
      ),
    );
  }
}
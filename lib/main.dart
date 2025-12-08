import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'src/models/cigarette_entry.dart';
import 'src/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Hive
  await Hive.initFlutter();

  // Registra o adapter gerado
  Hive.registerAdapter(CigaretteEntryAdapter());

  // Abre a box
  await Hive.openBox<CigaretteEntry>('cigarette_entries');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smokeless',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

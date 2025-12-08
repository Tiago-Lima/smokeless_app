import 'dart:async';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Duration timeSinceLast = Duration.zero;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    // Inicia o contador
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        timeSinceLast += const Duration(seconds: 1);
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String formatTime(Duration d) {
    final hours = d.inHours.toString().padLeft(2, '0');
    final minutes = (d.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  void registerCigarette() {
    setState(() {
      timeSinceLast = Duration.zero; // zera o contador temporariamente
    });

    //  Ainda não salva no Hive
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cigarro registrado!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smokeless"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {}, //  implementar depois
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

          const Text(
            "Tempo desde o último cigarro",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),

          Text(
            formatTime(timeSinceLast),
            style: const TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 40),

          ElevatedButton(
            onPressed: registerCigarette,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Registrar cigarro"),
          ),

          const SizedBox(height: 40),
        ],
      ),
      ),
      // Banner de anúncios placeholder
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.grey.shade300,
        child: const Center(
          child: Text("Banner de anúncio"),
        ),
      ),
    );
  }
}

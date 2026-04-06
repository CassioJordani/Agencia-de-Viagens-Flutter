import 'package:flutter/material.dart';
import 'paginas/tela_inicial.dart';

void main() {
  runApp(const MeuAppViagens());
}

class MeuAppViagens extends StatelessWidget {
  const MeuAppViagens({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agência Pôr do Sol',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 243, 212, 33)),
        useMaterial3: true,
      ),
      home: const TelaInicial(),
    );
  }
}
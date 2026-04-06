import 'package:flutter/material.dart';
import 'lista_viagens_page.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 243, 177, 33), Color.fromARGB(255, 243, 177, 33)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.flight_takeoff, size: 100, color: Colors.white),
            const Text(
              "Pôr do Sol Viagens",
              style: TextStyle(
                fontSize: 40, 
                color: Colors.white, 
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (_) => const ListaViagensPage())
                );
              },
              child: const Text("Explorar Destinos"),
            )
          ],
        ),
      ),
    );
  }
}
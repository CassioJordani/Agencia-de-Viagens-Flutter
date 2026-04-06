import 'package:flutter/material.dart';
import '../modelos/viagem.dart';

class DetalhesViagemPage extends StatelessWidget {
  final Viagem viagem;
  const DetalhesViagemPage({super.key, required this.viagem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(viagem.destino)),
      body: SingleChildScrollView( // Para evitar erro de overflow se o texto for longo
        child: Column(
          children: [
            Image.network(viagem.urlImagem, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(viagem.destino, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.date_range, color: Colors.orange),
                      const SizedBox(width: 10),
                      Text("Ida: ${viagem.dataIda.day}/${viagem.dataIda.month}/${viagem.dataIda.year}"),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.flight_land, color: Colors.orange),
                      const SizedBox(width: 10),
                      Text("Volta: ${viagem.dataVolta.day}/${viagem.dataVolta.month}/${viagem.dataVolta.year}"),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text("Descrição", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(viagem.descricao, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
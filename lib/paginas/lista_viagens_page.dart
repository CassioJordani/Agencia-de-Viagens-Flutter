import 'package:flutter/material.dart';
import '../modelos/viagem.dart';
import 'detalhes_viagem_page.dart';



class ListaViagensPage extends StatefulWidget {
  const ListaViagensPage({super.key});

  @override
  State<ListaViagensPage> createState() => _ListaViagensPageState();
}

class _ListaViagensPageState extends State<ListaViagensPage> {
  // Lista de dados inicial com exemplos
  final List<Viagem> _listaDeViagens = [
    Viagem(
      id: '1',
      destino: 'Rio de Janeiro',
      descricao: 'Visite as atrações turisticas.',
      preco: 2500.0,
      urlImagem: 'https://images.unsplash.com/photo-1483729558449-99ef09a8c325?q=80&w=800&auto=format&fit=crop',
      dataIda: DateTime(2026, 05, 10),
      dataVolta: DateTime(2026, 05, 20),
    ),
    Viagem(
      id: '2',
      destino: 'Porto de Galinhas',
      descricao: 'Conheça o Porto de Galinhas.',
      preco: 900.0,
      urlImagem: 'https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?q=80&w=800&auto=format&fit=crop',
      dataIda: DateTime(2026, 04, 01),
      dataVolta: DateTime(2026, 04, 03),
    ),
  ];

  // Função auxiliar para formatar a data para exibição brasileira
  String formatarData(DateTime data) {
    return "${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}";
  }

  // Função para abrir o seletor de data do sistema
  Future<DateTime?> _selecionarData(BuildContext context, DateTime dataInicial) async {
    return await showDatePicker(
      context: context,
      initialDate: dataInicial,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
  }

  void _abrirFormulario({Viagem? viagemExistente}) {
    final controleDestino = TextEditingController(text: viagemExistente?.destino ?? "");
    final controleDescricao = TextEditingController(text: viagemExistente?.descricao ?? "");
    final controlePreco = TextEditingController(text: viagemExistente?.preco.toString() ?? "");
    final controleImagem = TextEditingController(text: viagemExistente?.urlImagem ?? "");
    
    DateTime dataIda = viagemExistente?.dataIda ?? DateTime.now();
    DateTime dataVolta = viagemExistente?.dataVolta ?? DateTime.now().add(const Duration(days: 7));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder( // Necessário para atualizar as datas dentro do modal
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 20, right: 20, top: 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  viagemExistente == null ? "Cadastrar Pacote" : "Editar Pacote",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextField(controller: controleDestino, decoration: const InputDecoration(labelText: 'Destino (Ex: Maldivas)')),
                TextField(controller: controleDescricao, decoration: const InputDecoration(labelText: 'Descrição')),
                TextField(controller: controlePreco, decoration: const InputDecoration(labelText: 'Preço (R\$)'), keyboardType: TextInputType.number),
                TextField(controller: controleImagem, decoration: const InputDecoration(labelText: 'URL da Imagem (Link)')),
                
                const SizedBox(height: 15),
                // Seleção de Datas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      icon: const Icon(Icons.calendar_today),
                      label: Text("Ida: ${formatarData(dataIda)}"),
                      onPressed: () async {
                        final escolhida = await _selecionarData(context, dataIda);
                        if (escolhida != null) setModalState(() => dataIda = escolhida);
                      },
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.calendar_month),
                      label: Text("Volta: ${formatarData(dataVolta)}"),
                      onPressed: () async {
                        final escolhida = await _selecionarData(context, dataVolta);
                        if (escolhida != null) setModalState(() => dataVolta = escolhida);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: const Color.fromARGB(255, 242, 209, 133)),
                    onPressed: () {
                      setState(() {
                        if (viagemExistente == null) {
                          _listaDeViagens.add(Viagem(
                            id: DateTime.now().toString(),
                            destino: controleDestino.text,
                            descricao: controleDescricao.text,
                            preco: double.tryParse(controlePreco.text) ?? 0.0,
                            urlImagem: controleImagem.text,
                            dataIda: dataIda,
                            dataVolta: dataVolta,
                          ));
                        } else {
                          viagemExistente.destino = controleDestino.text;
                          viagemExistente.descricao = controleDescricao.text;
                          viagemExistente.preco = double.tryParse(controlePreco.text) ?? 0.0;
                          viagemExistente.urlImagem = controleImagem.text;
                          viagemExistente.dataIda = dataIda;
                          viagemExistente.dataVolta = dataVolta;
                        }
                      });
                      Navigator.pop(context);
                    },
                    child: Text(viagemExistente == null ? "Adicionar Viagem" : "Salvar"),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de Viagens"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: _listaDeViagens.isEmpty 
        ? const Center(child: Text("Nenhuma viagem cadastrada."))
        : ListView.builder(
            itemCount: _listaDeViagens.length,
            itemBuilder: (ctx, indice) {
              final viagem = _listaDeViagens[indice];
              return Card(
                elevation: 5,
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Column(
                  children: [
                    // Parte da Imagem
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.network(
                        viagem.urlImagem,
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 160,
                          color: Colors.grey[300],
                          child: const Icon(Icons.image_not_supported, size: 50),
                        ),
                      ),
                    ),
                    // Detalhes no Card
                    ListTile(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetalhesViagemPage(viagem: viagem))),
                      title: Text(viagem.destino, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Text("📅 ${formatarData(viagem.dataIda)} - ${formatarData(viagem.dataVolta)}"),
                          Text("💰 R\$ ${viagem.preco.toStringAsFixed(2)}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit, color: Colors.orange), onPressed: () => _abrirFormulario(viagemExistente: viagem)),
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => _listaDeViagens.removeAt(indice))),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        backgroundColor: const Color.fromARGB(255, 230, 177, 6), 
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
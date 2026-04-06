class Viagem {
  String id;
  String destino;
  String descricao;
  double preco;
  String urlImagem;
  DateTime dataIda;  
  DateTime dataVolta; 

  Viagem({
    required this.id,
    required this.destino,
    required this.descricao,
    required this.preco,
    required this.urlImagem,
    required this.dataIda,
    required this.dataVolta,
  });
}
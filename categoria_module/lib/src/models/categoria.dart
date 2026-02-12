class Categoria {
  int? id;
  String? nome;

  Categoria({
    this.id,
    this.nome,
  });

  Categoria.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nome = json['nome'];
  }
}

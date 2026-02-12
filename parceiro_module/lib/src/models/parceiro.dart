class Parceiro {
  int? id;
  int? idPolo;
  int? idUsuario;
  String? nome;
  String? telefone;
  String? observacao;
  double? desconto;
  String? logo;
  String? endereco;
  String? flgAtivo;
  List<int>? categorias;

  Parceiro(
      {this.id,
      this.idPolo,
      this.idUsuario,
      this.nome,
      this.telefone,
      this.observacao,
      this.desconto,
      this.logo,
      this.endereco,
      this.flgAtivo,
      this.categorias});

  Parceiro.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    idPolo = json['id_polo'];
    idUsuario = json['id_usuario'];
    nome = json['nome'];
    telefone = json['telefone'];
    observacao = json['observacao'];
    desconto = json['desconto']?.toDouble();
    logo = json['logo'];
    endereco = json['endereco'];
    flgAtivo = json['flg_ativo'];
    categorias =
        json['categorias'] != null ? json['categorias'].cast<int>() : [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['id_polo'] = idPolo;
    data['id_usuario'] = idUsuario;
    data['nome'] = nome;
    data['telefone'] = telefone;
    data['observacao'] = observacao;
    data['desconto'] = desconto;
    data['logo'] = logo;
    data['endereco'] = endereco;
    data['flg_ativo'] = flgAtivo;
    data['categorias'] = categorias;
    return data;
  }
}

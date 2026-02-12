class Movimento {
  int? idOrigem;
  int? idParceiro;
  String? tipoOrigem;
  int? idDestino;
  String? tipoDestino;
  double? valor;
  String? observacao;
  int? idPolo;

  // movimentos personalizados:
  String? nomeOrigem;
  String? nomeDestino;
  double? valorP;
  String? dataMovimento;
  String? tipo;

  // id para uso genérico
  int? id;

  // créditos
  double? creditosEmMovimentos;

  Movimento({
    this.idOrigem,
    this.id,
    this.creditosEmMovimentos,
    this.idParceiro,
    this.tipoOrigem,
    this.idDestino,
    this.tipoDestino,
    this.valor,
    this.observacao,
    this.idPolo,
    this.nomeOrigem,
    this.nomeDestino,
    this.valorP,
    this.dataMovimento,
    this.tipo,
  });

  Movimento.fromJsonCreditos(Map<String, dynamic> json) {
    creditosEmMovimentos =
        double.tryParse(json['creditos_movimentos'].toString());
  }

  Movimento.fromJsonAdm(Map<String, dynamic> json) {
    id = int.tryParse(json['id'].toString());
    nomeOrigem = json['nome_origem'];
    nomeDestino = json['nome_destino'];
    valorP = double.tryParse(json['valor'].toString());
    dataMovimento = json['data_movimento'];
    tipo = json['tipo'];
  }

  Movimento.fromJsonP(Map<String, dynamic> json) {
    nomeOrigem = json['nome_origem'];
    nomeDestino = json['nome_destino'];
    valorP = double.tryParse(json['valor'].toString());
    dataMovimento = json['data_movimento'];
    tipo = json['tipo'];
  }

  Movimento.fromJson(Map<String, dynamic> json) {
    idParceiro = int.tryParse(json['id_parceiro'].toString());
    idOrigem = int.tryParse(json['id_origem'].toString());
    nomeOrigem = json['nome_origem'];
    nomeDestino = json['nome_destino'];
    tipoOrigem = json['tipo_origem'];
    idDestino = int.tryParse(json['id_destino'].toString());
    tipoDestino = json['tipo_destino'];
    valor = double.tryParse(json['valor'].toString());
    observacao = json['observacao'];
    idPolo = int.tryParse(json['id_polo'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_parceiro'] = idParceiro;
    data['id_origem'] = idOrigem;
    data['nome_origem'] = nomeOrigem;
    data['nome_destino'] = nomeDestino;
    data['tipo_origem'] = tipoOrigem;
    data['id_destino'] = idDestino;
    data['tipo_destino'] = tipoDestino;
    data['valor'] = valor?.toDouble();
    data['observacao'] = observacao;
    data['id_polo'] = idPolo;
    return data;
  }

  Map<String, dynamic> toJsonP() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nome_origem'] = nomeOrigem;
    data['nome_destino'] = nomeDestino;
    data['valor'] = valorP;
    data['data_movimento'] = dataMovimento;
    data['tipo'] = tipo;
    return data;
  }
}

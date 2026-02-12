class Usuario {
  int? id;
  int? poloId;
  String? usuario;
  String? senha;
  String? email;
  String? telefone;
  String? cpf;
  String? creditos;
  String? flgTipo;
  String? flgAtivo;
  String? dataCadastro;

  Usuario({
    this.id,
    this.poloId,
    this.usuario,
    this.senha,
    this.telefone,
    this.email,
    this.cpf,
    this.creditos,
    this.flgTipo,
    this.flgAtivo,
    this.dataCadastro,
  });

  // 👇 Adicione isso logo abaixo do construtor
  double get creditosAsDouble => double.tryParse(creditos ?? '0') ?? 0.0;

  Usuario.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    poloId = json['polo_id'];
    usuario = json['usuario'];
    senha = json['senha'];
    telefone = json['telefone'];
    email = json['email'];
    cpf = json['cpf'];
    creditos = json['creditos'];
    flgTipo = json['flgTipo'];
    flgAtivo = json['flgAtivo'];
    dataCadastro = json['dataCadastro'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['polo_id'] = poloId;
    data['usuario'] = usuario;
    data['senha'] = senha;
    data['telefone'] = telefone;
    data['email'] = email;
    data['cpf'] = cpf;
    data['creditos'] = creditos;
    data['flgTipo'] = flgTipo;
    data['flgAtivo'] = flgAtivo;
    data['dataCadastro'] = dataCadastro;
    return data;
  }
}

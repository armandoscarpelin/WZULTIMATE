class User {
  int? id;
  int? poloId;
  String? usuario;
  String? senha;
  String? email;
  String? cpf;
  String? flgTipo;
  String? creditos;

  User({
    this.id,
    this.poloId,
    this.usuario,
    this.senha,
    this.email,
    this.cpf,
    this.flgTipo,
    this.creditos,
  });

  // Método fromJson atualizado
  User.fromJson(Map<String, dynamic> json) {
    id = int.tryParse(json['id'] ?? ''); // Convertendo ID para inteiro
    poloId = int.tryParse(json['polo_id'] ?? ''); // Convertendo ID para inteiro
    usuario = json['usuario'];
    senha = json['senha']; // Adicionado campo de senha
    email = json['email'];
    cpf = json['cpf']; // Adicionado campo de CPF
    flgTipo = json['flg_tipo'];
    creditos = json['creditos'];
  }

  // Método toJson opcional para facilitar a serialização
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['polo_id'] = poloId;
    data['usuario'] = usuario;
    data['senha'] = senha;
    data['email'] = email;
    data['cpf'] = cpf;
    data['flg_tipo'] = flgTipo;
    data['creditos'] = creditos;
    return data;
  }
}

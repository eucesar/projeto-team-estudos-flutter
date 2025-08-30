class Team {
  // Propriedades do time
  final int id;      // Identificador único do time
  final String name; // Nome do time
  final String logo; // Caminho da imagem/logo do time

  // Construtor do Team (obrigatório passar os 3 atributos)
  Team({
    required this.id,
    required this.name,
    required this.logo,
  });

  // Construtor de fábrica que cria um Team a partir de um JSON (Map)
  factory Team.fromJson(Map<String, dynamic> json) => Team(
        id: json['id'] as int,
        name: json['name'] as String,
        logo: json['logo'] as String,
      );

  // Converte o objeto Team para JSON (Map), útil para salvar em SharedPreferences
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'logo': logo,
      };
}

import 'dart:convert'; 
// Para converter objetos em JSON (jsonEncode) e JSON em objetos (jsonDecode)

import 'package:shared_preferences/shared_preferences.dart'; 
// Biblioteca que permite salvar e ler dados simples no dispositivo, 
// como se fosse um banco de dados chave-valor (local storage).

import 'package:projeto_favorite_team_estudos/model/team.dart'; 
// Importa o modelo Team, que será salvo/carregado.

class UserSettingsRepository {
  // Chave usada para identificar o time salvo no SharedPreferences
  static const _key = 'favorite_team';

  // Lê o time salvo do SharedPreferences
  Future<Team?> getTeam() async {
    final prefs = await SharedPreferences.getInstance(); 
    // Pega a instância do SharedPreferences

    final jsonStr = prefs.getString(_key); 
    // Busca a string salva na chave 'favorite_team'

    if (jsonStr == null) return null; 
    // Se não tiver nada salvo, retorna null

    try {
      // Converte a string JSON em Map
      final map = jsonDecode(jsonStr) as Map<String, dynamic>; 

      // Cria um objeto Team a partir do Map
      return Team.fromJson(map); 
    } catch (_) {
      // Se der erro na conversão, retorna null
      return null;
    }
  }

  // Salva um time no SharedPreferences
  Future<void> setTeam(Team team) async {
    final prefs = await SharedPreferences.getInstance(); 
    // Pega a instância do SharedPreferences

    await prefs.setString(
      _key, 
      jsonEncode(team.toJson()), 
      // Converte o objeto Team para JSON (string) e salva
    );
  }

  // Remove o time salvo do SharedPreferences
  Future<void> clearTeam() async {
    final prefs = await SharedPreferences.getInstance(); 
    // Pega a instância do SharedPreferences

    await prefs.remove(_key); 
    // Remove a chave 'favorite_team' e o valor associado
  }
}

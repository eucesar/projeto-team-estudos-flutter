import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:projeto_favorite_team_estudos/model/team.dart';

class TeamsRepository {
  final String assetPath;

  TeamsRepository({this.assetPath = 'assets/data/teams.json'});

  Future<List<Team>> load() async {
    // Carrega o JSON do arquivo em assets
    final jsonStr = await rootBundle.loadString(assetPath);

    // Decodifica a string JSON em uma lista dinâmica
    final list = jsonDecode(jsonStr) as List;

    // Converte cada item do JSON em um objeto Team
    return list
        .map((e) => Team.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}

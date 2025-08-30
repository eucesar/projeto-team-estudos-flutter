import 'package:flutter/material.dart';
import 'package:projeto_favorite_team_estudos/data/teams_repository.dart';
import 'package:projeto_favorite_team_estudos/data/user_settings_repository.dart';
import 'package:projeto_favorite_team_estudos/model/team.dart';

class SelectScreen extends StatelessWidget {
  const SelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Repositório que salva o time escolhido no SharedPreferences
    final userSettingsRepository = UserSettingsRepository();

    // Repositório que carrega a lista de times a partir do arquivo JSON
    final teamsRepository = TeamsRepository();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Escolha seu time'),
      ),
      // Usa FutureBuilder para carregar a lista de times de forma assíncrona
      body: FutureBuilder<List<Team>>(
        future: teamsRepository.load(), // chama load() para buscar os times
        builder: (context, snapshot) {
          // Enquanto carrega → mostra indicador de progresso
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Se der erro ao carregar
          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar times: ${snapshot.error}'),
            );
          }

          // Recupera os times carregados
          final teams = snapshot.data ?? [];

          // Caso o JSON esteja vazio
          if (teams.isEmpty) {
            return const Center(
              child: Text('Nenhum time encontrado.'),
            );
          }

          // Se os times foram carregados corretamente
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: teams.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8), // espaçamento entre os cards
            itemBuilder: (context, index) {
              final t = teams[index]; // pega o time atual
              return Card(
                clipBehavior: Clip.antiAlias, // recorte suave
                child: InkWell(
                  // Quando o usuário tocar no card
                  onTap: () async {
                    await userSettingsRepository.setTeam(t); // salva o time escolhido
                    if (context.mounted) Navigator.pop(context); // volta para a Home
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Logo do time
                        Image.asset(
                          t.logo,
                          width: 56,
                          height: 56,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 12),
                        // Nome do time
                        Expanded(
                          child: Text(
                            t.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        // Ícone de "avançar"
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

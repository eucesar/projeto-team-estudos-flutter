import 'package:flutter/material.dart';
import 'package:projeto_favorite_team_estudos/data/user_settings_repository.dart';
import 'package:projeto_favorite_team_estudos/model/team.dart';
import 'package:projeto_favorite_team_estudos/routes.dart';

// Tela principal do app
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Repositório responsável por salvar/buscar o time favorito
  final userSettingsRepository = UserSettingsRepository();

  // Future que armazena a busca do time favorito no SharedPreferences
  Future<Team?>? _future;

  @override
  void initState() {
    super.initState();
    // Quando a tela é criada, já carregamos o time salvo
    _reload();
  }

  // Atualiza o _future com o time salvo no repositório
  void _reload() {
    _future = userSettingsRepository.getTeam();
  }

  // Vai para a tela de seleção de time
  // e quando voltar, atualiza a tela para mostrar o novo time escolhido
  Future<void> _goSelect() async {
    await Navigator.pushNamed(context, Routes.select);
    setState(_reload); // força o rebuild com o novo time salvo
  }

  // Remove o time favorito salvo e atualiza a tela
  Future<void> _removeFavorite() async {
    await userSettingsRepository.clearTeam();
    setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold é a estrutura padrão da tela → contém AppBar e Body
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Time Favorito'),
        actions: [
          // Botão na AppBar para trocar o time
          IconButton(
            tooltip: 'Trocar time',
            icon: const Icon(Icons.swap_horiz),
            onPressed: _goSelect, // abre tela de seleção
          ),
        ],
      ),
      // Usa FutureBuilder para esperar carregar o time salvo
      body: FutureBuilder<Team?>(
        future: _future, // pega o time salvo
        builder: (context, snapshot) {
          // Enquanto carrega → mostra loading
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Pega o time retornado (pode ser null se não tiver nada salvo)
          final team = snapshot.data;

          // Estrutura da tela quando o Future já retornou
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Column(
                children: [
                  // Card central que mostra o logo do time (ou imagem genérica)
                  Card(
                    elevation: 2, // sombra
                    clipBehavior: Clip.antiAlias, // recorte dos cantos
                    child: InkWell(
                      onTap: _goSelect, // se clicar no card → abre seleção de time
                      child: Stack(
                        children: [
                          // Mostra imagem do time ou imagem genérica
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              team == null
                                  ? 'assets/images/generico.png'
                                  : team.logo,
                              width: 160,
                              height: 160,
                              fit: BoxFit.contain,
                            ),
                          ),
                          // Se já tiver um time, aparece o botão de deletar no canto superior direito
                          if (team != null)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4.0),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: _removeFavorite, // remove o time favorito
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Texto abaixo da imagem
                  Text(
                    team == null
                        ? 'Você ainda não escolheu seu time favorito.\nClique na imagem acima.'
                        : team.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

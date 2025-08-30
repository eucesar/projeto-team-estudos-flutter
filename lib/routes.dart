import 'package:flutter/material.dart';
import 'package:projeto_favorite_team_estudos/screens/home/home_screen.dart';
import 'package:projeto_favorite_team_estudos/screens/select/select_screen.dart';

class Routes {
  // Nome da rota inicial (HomeScreen)
  static const String home = '/';

  // Nome da rota da tela de seleção (SelectScreen)
  static const String select = '/select';

  // Função que gera as rotas dinamicamente com base no nome
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Se a rota pedida for "/", abre a HomeScreen
      case home:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(),
        );

      // Se a rota pedida for "/select", abre a SelectScreen
      case select:
        return MaterialPageRoute(
          builder: (_) => SelectScreen(),
        );

      // Se a rota não for encontrada, mostra uma tela de erro simples
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Rota não encontrada!'),
            ),
          ),
        );
    }
  }
}

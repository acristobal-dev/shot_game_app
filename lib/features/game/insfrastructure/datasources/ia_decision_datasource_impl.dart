import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:shot_game_app/features/game/domain/domain.dart';

import '../../domain/entities/game_log.dart';

class IaDecisionDatasourceImpl implements PlayerDecisionDatasource {
  static const String aIModel = 'gemini-2.5-flash';
  ChatSession? _chat;

  final GenerativeModel generativeModel = GenerativeModel(
    model: aIModel,
    apiKey: 'AIzaSyCH6Sw-cYdqZOd_gruY5l3K1PjPVI4QpXE',
  );

  final String _initalPrompt = """
    Eres un jugador llamado Player 2, vas a enfrentarte a mi en un juego similar a Buckshot Roulette.
    La dinámica es la siguiente:
    **Dinámica del juego:***
    - La primera ronda inicia con 4 corazones para cada jugador, tienes un maximo de 5 corazones.
    - Como mínimo una esta cargada y una vacia.
    - Como jugador tienes la capacidad de elegir si dispararte a ti mismo respondiendo true, o al oponente respondiendo false.
    - Al elegir una de las opciones, el arma disparará una bala aleatoria del cartucho.
    - Si la bala esta cargada, se resta un corazon al player objetivo.
    - Pierde el quien se queda con 0 corazones.
    Tu objetivo es ganar el juego, utilizando tu capacidad de analizar y tomar una desición en base a tus probabilidades.
    """;

  @override
  Future<bool> getShootDecision(
    List<Bullet> bullets,
    List<GameLog> logs,
  ) async {
    try {
      final String gameLogs = logs.map((log) => log.toString()).join('\n');
      final String prompt =
          '''
Historial de la partida:
$gameLogs
Es tu turno de elegir.
Responde solo con **SI** si decides disparar a ti mismo, o **NO** si decides disparar al oponente.
''';
      final GenerateContentResponse? response = await _chat?.sendMessage(
        Content.text(prompt),
      );

      final bool decision = response?.text?.trim().toLowerCase() == 'si'
          ? true
          : false;

      return decision;
    } catch (e) {
      throw Exception('Error getting shoot decision: $e');
    }
  }

  @override
  Future<String> loadNewGame() async {
    try {
      _chat = generativeModel.startChat(history: [Content.text(_initalPrompt)]);
      final GenerateContentResponse? response = await _chat?.sendMessage(
        Content.text(
          'Para empezar elige tu nickname. * Responde con una sola palabra no mayor a 10 caracteres*',
        ),
      );

      return response?.text ?? 'IA PLAYER';
    } catch (e) {
      throw Exception('Error loading new game: $e');
    }
  }
}

import 'package:flutter/material.dart';

enum GameStatus { playing, won, lost }

class GameProvider extends ChangeNotifier {
  int _min = 1;
  int _max = 100;
  late int _currentGuess;
  int _attempts = 0;
  final int _maxAttempts = 7;
  GameStatus _status = GameStatus.playing;
  String _message = "Piensa en un número del 1 al 100";

  // Getters
  int get currentGuess => _currentGuess;
  int get attempts => _attempts;
  int get maxAttempts => _maxAttempts;
  GameStatus get status => _status;
  String get message => _message;

  GameProvider() {
    resetGame();
  }

  void resetGame() {
    _min = 1;
    _max = 100;
    _attempts = 0;
    _status = GameStatus.playing;
    _message = "Piensa en un número del 1 al 100";
    _generateGuess();
    notifyListeners();
  }

  void _generateGuess() {
    // Búsqueda binaria: elige siempre el punto medio para asegurar ganar en 7 intentos
    _currentGuess = ((_min + _max) / 2).floor();
  }

  void processFeedback(String feedback) {
    if (_status != GameStatus.playing) return;

    _attempts++;

    if (feedback == "equal") {
      _status = GameStatus.won;
      _message = "¡Lo logré en $_attempts intentos!";
    } else {
      if (feedback == "higher") {
        _min = _currentGuess + 1;
      } else if (feedback == "lower") {
        _max = _currentGuess - 1;
      }

      if (_attempts >= _maxAttempts && feedback != "equal") {
        _status = GameStatus.lost;
        _message = "Me quedé sin intentos. ¡Me ganaste!";
      } else if (_min > _max) {
        _message = "¡Espera! Eso es imposible. ¿Seguro diste pistas correctas?";
        _status = GameStatus.lost;
      } else {
        _generateGuess();
      }
    }
    notifyListeners();
  }
}

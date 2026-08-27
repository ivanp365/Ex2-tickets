import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/residue.dart';
import '../models/question.dart';
import '../models/game_state.dart';
import '../services/audio_service.dart';

class GameProvider extends ChangeNotifier {
  GameState _state = const GameState();
  final Random _random = Random();

  final List<Question> _usedQuestions = [];
  DifficultyLevel _currentDifficulty = DifficultyLevel.primary;

  GameState get state => _state;
  DifficultyLevel get currentDifficulty => _currentDifficulty;

  /// Cambia el nivel de dificultad y reproduce el sonido de selección
  void setDifficulty(DifficultyLevel level) {
    _currentDifficulty = level;
    AudioService.playSelect(); // 🎵 Suena al escoger Primaria o Secundaria
    notifyListeners();
  }

  /// Inicia una nueva partida y activa la música ambiente en loop desde el inicio
  void startGame() {
    _usedQuestions.clear();
    final shuffled = List<Residue>.from(allResidues)..shuffle(_random);
    final roundResidues = shuffled.take(6).toList();

    _state = GameState(
      status: GameStatus.playing,
      currentRound: 0,
      totalRounds: 6,
      score: 0,
      coins: 0,
      lives: 3,
      correctAnswers: 0,
      currentResidue: roundResidues.first,
      roundResidues: roundResidues,
    );

    // Arranca la música de fondo en loop
    AudioService.startAmbient();

    notifyListeners();
  }

  /// Cuando el residuo pasa por encima de un contenedor (Hover)
  void setHoveredContainer(String? containerId) {
    if (containerId != null && _state.hoveredContainerId != containerId) {
      AudioService
          .playSelect(); // 🎵 Suena cuando el recurso pasa por los contenedores
    }
    _state = _state.copyWith(hoveredContainerId: containerId);
    notifyListeners();
  }

  void setDragging(bool dragging) {
    _state = _state.copyWith(isDragging: dragging);
    notifyListeners();
  }

  Future<void> handleDrop(String containerId) async {
    final residue = _state.currentResidue;
    if (residue == null || _state.isTransitioning) return;

    final isCorrect = residue.containerId == containerId;

    if (isCorrect) {
      HapticFeedback.mediumImpact();
      await AudioService.playCorrect();
      _state = _state.copyWith(
        score: _state.score + 100,
        coins: _state.coins + 10,
        correctAnswers: _state.correctAnswers + 1,
        showParticles: true,
        showFloatingScore: true,
        floatingScoreValue: 100,
        hoveredContainerId: null,
        isTransitioning: true,
      );
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 1200));
      _nextRound();
    } else {
      HapticFeedback.heavyImpact();
      await AudioService.playIncorrect();
      final newLives = _state.lives - 1;
      _state = _state.copyWith(
        lives: newLives,
        shakingContainerId: containerId,
        hoveredContainerId: null,
      );
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 600));
      _state = _state.copyWith(shakingContainerId: null);
      notifyListeners();

      if (newLives <= 0) {
        await Future.delayed(const Duration(milliseconds: 300));
        _state = _state.copyWith(status: GameStatus.results);
        AudioService.stopAmbient();
        AudioService.playResults();
        notifyListeners();
      } else {
        _state = _state.copyWith(
          status: GameStatus.question,
          currentQuestion: getRandomQuestion(),
        );
        notifyListeners();
      }
    }
  }

  void _nextRound() {
    if (_state.currentRound + 1 >= _state.totalRounds) {
      _state = _state.copyWith(
        status: GameStatus.results,
        showParticles: false,
        showFloatingScore: false,
        isTransitioning: false,
      );
      AudioService.stopAmbient();
      AudioService.playResults();
    } else {
      final nextRound = _state.currentRound + 1;
      _state = _state.copyWith(
        currentRound: nextRound,
        currentResidue: _state.roundResidues[nextRound],
        showParticles: false,
        showFloatingScore: false,
        isTransitioning: false,
      );
    }
    notifyListeners();
  }

  void answerQuestion(bool isCorrect) {
    if (isCorrect) {
      _state = _state.copyWith(
        score: _state.score + 50,
        status: GameStatus.playing,
      );
    } else {
      _state = _state.copyWith(status: GameStatus.playing);
    }
    notifyListeners();
  }

  Question getRandomQuestion() {
    final available = questionBank.where((q) {
      return q.level == _currentDifficulty && !_usedQuestions.contains(q);
    }).toList();

    if (available.isEmpty) {
      _usedQuestions.clear();
      return getRandomQuestion();
    }

    final randomIndex = _random.nextInt(available.length);
    final selectedQuestion = available[randomIndex];
    _usedQuestions.add(selectedQuestion);

    return selectedQuestion;
  }

  void reset() {
    _usedQuestions.clear();
    _state = const GameState();
    AudioService.stopAmbient();
    notifyListeners();
  }
}

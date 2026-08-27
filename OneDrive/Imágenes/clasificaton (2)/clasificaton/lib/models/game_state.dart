import 'residue.dart';
import 'question.dart';

/// Estados posibles del juego.
enum GameStatus { playing, question, results, paused }

/// Estado inmutable del juego que maneja el provider.
class GameState {
  final GameStatus status;
  final int currentRound; // 0 a 5
  final int totalRounds;
  final int score;
  final int coins;
  final int lives;
  final int correctAnswers;
  final Residue? currentResidue;
  final List<Residue> roundResidues; // Residuos de la partida actual
  final bool isDragging;
  final String? hoveredContainerId;
  final bool showFloatingScore;
  final int floatingScoreValue;
  final bool showParticles;
  final String? shakingContainerId;
  final bool isTransitioning;
  final Question? currentQuestion;

  const GameState({
    this.status = GameStatus.playing,
    this.currentRound = 0,
    this.totalRounds = 6,
    this.score = 0,
    this.coins = 0,
    this.lives = 3,
    this.correctAnswers = 0,
    this.currentResidue,
    this.roundResidues = const [],
    this.isDragging = false,
    this.hoveredContainerId,
    this.showFloatingScore = false,
    this.floatingScoreValue = 0,
    this.showParticles = false,
    this.shakingContainerId,
    this.isTransitioning = false,
    this.currentQuestion,
  });

  double get progress => currentRound / totalRounds;

  GameState copyWith({
    GameStatus? status,
    int? currentRound,
    int? totalRounds,
    int? score,
    int? coins,
    int? lives,
    int? correctAnswers,
    Residue? currentResidue,
    List<Residue>? roundResidues,
    bool? isDragging,
    String? hoveredContainerId,
    bool? showFloatingScore,
    int? floatingScoreValue,
    bool? showParticles,
    String? shakingContainerId,
    bool? isTransitioning,
    Question? currentQuestion,
  }) {
    return GameState(
      status: status ?? this.status,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      score: score ?? this.score,
      coins: coins ?? this.coins,
      lives: lives ?? this.lives,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      currentResidue: currentResidue ?? this.currentResidue,
      roundResidues: roundResidues ?? this.roundResidues,
      isDragging: isDragging ?? this.isDragging,
      hoveredContainerId: hoveredContainerId ?? this.hoveredContainerId,
      showFloatingScore: showFloatingScore ?? this.showFloatingScore,
      floatingScoreValue: floatingScoreValue ?? this.floatingScoreValue,
      showParticles: showParticles ?? this.showParticles,
      shakingContainerId: shakingContainerId ?? this.shakingContainerId,
      isTransitioning: isTransitioning ?? this.isTransitioning,
      currentQuestion: currentQuestion ?? this.currentQuestion,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../services/audio_service.dart'; // 🎵 Importamos el servicio de audio
import 'menu_screen.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..forward();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameProvider>();
    final state = game.state;
    final isPerfect = state.correctAnswers == state.totalRounds;

    String title, subtitle;
    Color titleColor;
    if (isPerfect) {
      title = '⭐ PERFECTO ⭐';
      subtitle = '¡CLASIFICACIÓN PERFECTA!';
      titleColor = Colors.amber;
    } else if (state.correctAnswers >= 4) {
      title = '⭐ BIEN HECHO ⭐';
      subtitle = '¡Sigues aprendiendo!';
      titleColor = Colors.green;
    } else {
      title = '📚 SIGUE APRENDIENDO';
      subtitle = '¡La práctica hace al maestro!';
      titleColor = Colors.orange;
    }

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/images/backgrounds/fondo.jpg'),
            fit: BoxFit.cover),
      ),
      child: Container(
        color: Colors.black.withValues(alpha: 0.6),
        child: SafeArea(
          child: Stack(
            children: [
              ...List.generate(20, (index) {
                final left = (index * 37) % MediaQuery.of(context).size.width;
                return AnimatedBuilder(
                  animation: _confettiController,
                  builder: (_, __) {
                    final progress = _confettiController.value;
                    final top = -50 +
                        progress * (MediaQuery.of(context).size.height + 100);
                    return Positioned(
                      left: left.toDouble(),
                      top: top,
                      child: Opacity(
                        opacity: 1 - progress,
                        child: Text(['🍃', '⭐', '🌿', '🍂'][index % 4],
                            style: const TextStyle(fontSize: 24)),
                      ),
                    );
                  },
                );
              }),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🌿 ¡NIVEL COMPLETADO! 🌿',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black87, blurRadius: 6)
                            ])),
                    const SizedBox(height: 20),
                    Text(title,
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: titleColor,
                            shadows: const [
                              Shadow(color: Colors.black54, blurRadius: 4)
                            ])),
                    const SizedBox(height: 8),
                    if (isPerfect)
                      Text(subtitle,
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.amberAccent)),
                    const SizedBox(height: 30),
                    Text(
                        '${state.correctAnswers} / ${state.totalRounds} ACIERTOS',
                        style: const TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 16),
                    Text('PUNTAJE: ${state.score}',
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 12),
                    Text('+${state.score} XP',
                        style:
                            const TextStyle(fontSize: 18, color: Colors.amber)),
                    Text('+${state.coins} EcoCoins',
                        style: const TextStyle(
                            fontSize: 18, color: Colors.greenAccent)),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      onPressed: () {
                        AudioService
                            .playButton(); // 🎵 Sonido al jugar de nuevo
                        game.reset();
                        game.startGame();
                      },
                      icon: const Icon(Icons.replay),
                      label: const Text('JUGAR DE NUEVO',
                          style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        AudioService
                            .playButton(); // 🎵 Sonido al volver al menú
                        game.reset();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const MenuScreen()),
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.home),
                      label: const Text('VOLVER AL MENÚ',
                          style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

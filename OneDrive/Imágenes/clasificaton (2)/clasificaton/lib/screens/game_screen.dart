import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import '../providers/game_provider.dart';
import '../widgets/hud.dart';
import '../widgets/draggable_residue.dart';
import '../widgets/container_bin.dart';
import '../widgets/particle_effect.dart';
import '../widgets/floating_score.dart';
import '../services/audio_service.dart'; // 🎵 Importamos el servicio de audio
import 'question_overlay.dart';
import 'results_screen.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.height < 700;

    return Scaffold(
      body: Consumer<GameProvider>(
        builder: (context, game, child) {
          final state = game.state;
          if (state.status == GameStatus.results) return const ResultsScreen();

          return Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/backgrounds/fondo.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.3),
                        Colors.black.withValues(alpha: 0.1),
                        Colors.black.withValues(alpha: 0.4),
                      ],
                    ),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        const Hud(),
                        SizedBox(height: isSmall ? 2 : 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 2.0),
                          child: Column(
                            children: [
                              Center(
                                child: Image.asset(
                                  'assets/images/ui/logo_clasificaton.png',
                                  height: 85,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => const Text(
                                    'CLASIFICATÓN',
                                    style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.greenAccent,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 6),
                                    decoration: BoxDecoration(
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            'assets/images/ui/recuadro_contador.png'),
                                        fit: BoxFit.fill,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    constraints: const BoxConstraints(
                                        minWidth: 110, minHeight: 32),
                                    child: Center(
                                      child: Text(
                                        'Residuo ${state.currentRound + 1} / ${state.totalRounds}',
                                        style: const TextStyle(
                                          color: Color(0xFF4A2E12),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: isSmall ? 2 : 4),
                        Expanded(
                          flex: 3,
                          child: Center(
                            child: Container(
                              width: size.width * 0.92,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/ui/recuadro_residuo.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                              height:
                                                  constraints.maxHeight * 0.08),
                                          Text(
                                            '¿En qué contenedor va este residuo?',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: isSmall ? 15 : 18,
                                              color: const Color(0xFF3B2414),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(
                                              height:
                                                  constraints.maxHeight * 0.04),
                                          if (state.currentResidue != null)
                                            DraggableResidue(
                                              residue: state.currentResidue!,
                                              isVisible: !state.isTransitioning,
                                            ),
                                          SizedBox(
                                              height:
                                                  constraints.maxHeight * 0.02),
                                          Text(
                                            state.currentResidue?.name ?? '',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: isSmall ? 13 : 15,
                                              color: const Color(0xFF6B4423),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(
                                              height:
                                                  constraints.maxHeight * 0.04),
                                          if (state.showParticles ||
                                              state.showFloatingScore)
                                            SizedBox(
                                              height: 40,
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  ParticleEffect(
                                                      active:
                                                          state.showParticles),
                                                  FloatingScore(
                                                    active:
                                                        state.showFloatingScore,
                                                    value: state
                                                        .floatingScoreValue,
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: isSmall ? 2 : 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ContainerBin(
                                containerId: 'blanco',
                                label: 'APROVECHABLES',
                                isHovered: state.hoveredContainerId == 'blanco',
                                isShaking: state.shakingContainerId == 'blanco',
                                onAccept: (_) => game.handleDrop('blanco'),
                              ),
                              const SizedBox(width: 2),
                              ContainerBin(
                                containerId: 'verde',
                                label: 'ORGÁNICO',
                                isHovered: state.hoveredContainerId == 'verde',
                                isShaking: state.shakingContainerId == 'verde',
                                onAccept: (_) => game.handleDrop('verde'),
                              ),
                              const SizedBox(width: 2),
                              ContainerBin(
                                containerId: 'rojo',
                                label: 'PELIGROSO',
                                isHovered: state.hoveredContainerId == 'rojo',
                                isShaking: state.shakingContainerId == 'rojo',
                                onAccept: (_) => game.handleDrop('rojo'),
                              ),
                              const SizedBox(width: 2),
                              ContainerBin(
                                containerId: 'negro',
                                label: 'NO APROV.',
                                isHovered: state.hoveredContainerId == 'negro',
                                isShaking: state.shakingContainerId == 'negro',
                                onAccept: (_) => game.handleDrop('negro'),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: isSmall ? 4 : 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3D2314),
                            border: Border(
                                top: BorderSide(
                                    color: Colors.amber.shade800, width: 3)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _GameNavBarItem(
                                icon: Icons.book,
                                label: 'Instrucciones',
                                onTap: () {
                                  AudioService
                                      .playButton(); // 🎵 Sonido al abrir instrucciones
                                  _showInstructions(context);
                                },
                              ),
                              _GameNavBarItem(
                                icon: Icons.emoji_events,
                                label: 'Logros',
                                onTap: () {
                                  AudioService.playButton();
                                },
                              ),
                              GestureDetector(
                                onTap: () {
                                  AudioService
                                      .playButton(); // 🎵 Sonido al volver al inicio
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2E5A27),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.amber, width: 2),
                                  ),
                                  child: const Icon(Icons.home,
                                      color: Colors.amber, size: 26),
                                ),
                              ),
                              _GameNavBarItem(
                                icon: Icons.person,
                                label: 'Perfil',
                                onTap: () {
                                  AudioService.playButton();
                                },
                              ),
                              _GameNavBarItem(
                                icon: Icons.settings,
                                label: 'Ajustes',
                                onTap: () {
                                  AudioService.playButton();
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (state.status == GameStatus.question &&
                  state.currentQuestion != null)
                QuestionOverlay(
                  key: ValueKey(state.currentQuestion!.text),
                  question: state.currentQuestion!,
                  onAnswer: game.answerQuestion,
                ),
            ],
          );
        },
      ),
    );
  }

  void _showInstructions(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDD0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFF8B5A2B), width: 3),
        ),
        title: const Row(
          children: [
            Icon(Icons.book, color: Color(0xFF8B5A2B)),
            SizedBox(width: 8),
            Text('Guía de Contenedores',
                style: TextStyle(
                    color: Color(0xFF4A3525),
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ],
        ),
        content: const SingleChildScrollView(
          child: Text(
            '''⚪ Blanco (Aprovechables): Plástico, papel, cartón, vidrio, metales.
🟢 Verde (Orgánicos): Restos de comida, cáscaras, hojas.
🔴 Rojo (Peligrosos): Pilas, químicos, baterías, focos.
⚫ Negro (No Aprovechables): Servilletas sucias, papel higiénico, basura ordinaria.

¡Arrastra cada residuo al contenedor correcto para ganar puntos y cuidar el planeta!''',
            style:
                TextStyle(color: Color(0xFF4A3525), fontSize: 13, height: 1.4),
          ),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700),
            onPressed: () {
              AudioService.playButton(); // 🎵 Sonido al cerrar instrucciones
              Navigator.pop(context);
            },
            child: const Text('¡Continuar jugando!',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _GameNavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _GameNavBarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 9),
          ),
        ],
      ),
    );
  }
}

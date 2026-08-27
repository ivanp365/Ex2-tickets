import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clasificaton/providers/game_provider.dart';
import 'package:clasificaton/screens/game_screen.dart';
import '../services/audio_service.dart'; // 🎵 Importamos el servicio de audio

class InstructionsScreen extends StatefulWidget {
  const InstructionsScreen({super.key});

  @override
  State<InstructionsScreen> createState() => _InstructionsScreenState();
}

class _InstructionsScreenState extends State<InstructionsScreen>
    with TickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnimation;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.93).animate(
      CurvedAnimation(parent: _pressController, curve: Curves.easeInOut),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _startGame(BuildContext context) {
    AudioService.playButton(); // 🎵 Sonido al hacer clic en comenzar
    final game = context.read<GameProvider>();
    game.reset();
    game.startGame();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const GameScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;

                return Stack(
                  children: [
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Image.asset(
                        'assets/images/ui/instrucciones.png',
                        fit: BoxFit.fitWidth,
                        width: w,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFFFFFDD0),
                            height: h,
                            child: const Center(
                              child: Text(
                                'Error al cargar la imagen de instrucciones',
                                style: TextStyle(
                                    color: Colors.brown,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      top: h * 0.022,
                      left: w * 0.055,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          AudioService
                              .playButton(); // 🎵 Sonido al presionar flecha atrás
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: w * 0.13,
                          height: w * 0.13,
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: h * 0.008,
                      left: w * 0.12,
                      right: w * 0.12,
                      child: Center(
                        child: GestureDetector(
                          onTapDown: (_) => _pressController.forward(),
                          onTapUp: (_) {
                            _pressController.reverse();
                            _startGame(context);
                          },
                          onTapCancel: () => _pressController.reverse(),
                          child: ScaleTransition(
                            scale: _scaleAnimation,
                            child: AnimatedBuilder(
                              animation: _pulseAnimation,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _pulseAnimation.value,
                                  child: child,
                                );
                              },
                              child: Image.asset(
                                'assets/images/ui/comencemos.png',
                                height: 55,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return ElevatedButton(
                                    onPressed: () => _startGame(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade700,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 40, vertical: 14),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                    ),
                                    child: const Text('¡ENTENDIDO, COMENCEMOS!',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/question.dart';
import '../providers/game_provider.dart';
import '../services/audio_service.dart'; // 🎵 Importamos el servicio de audio
import 'instructions_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutBack,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _navigateToInstructions(BuildContext context) {
    AudioService.playButton(); // 🎵 Sonido de botón al ir a instrucciones
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const InstructionsScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                Colors.black.withValues(alpha: 0.4),
                Colors.black.withValues(alpha: 0.2),
                Colors.black.withValues(alpha: 0.5),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.amber.shade700, width: 2),
                        ),
                        child: IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () {
                            AudioService
                                .playButton(); // 🎵 Sonido al retroceder
                            // Acción de retroceso si aplica
                          },
                        ),
                      ),
                      const Row(
                        children: [
                          _TopBadge(
                            iconAsset: 'assets/images/ui/eco_coin.png',
                            fallbackIcon: Icons.eco,
                            label: '235',
                            color: Colors.amber,
                          ),
                          SizedBox(width: 10),
                          _TopBadge(
                            iconAsset: 'assets/images/ui/xp_star.png',
                            fallbackIcon: Icons.star,
                            label: '620',
                            color: Colors.amberAccent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            const SizedBox(height: 5),
                            Image.asset(
                              'assets/images/ui/logo_clasificaton.png',
                              height: 110,
                              errorBuilder: (_, __, ___) => const Text(
                                'CLASIFICATÓN',
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Image.asset(
                              'assets/images/ui/texto_nivel.png.png',
                              height: 65,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Text(
                                '🌱 Elige el nivel que quieres jugar 🌱',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(color: Colors.black, blurRadius: 4)
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Consumer<GameProvider>(
                              builder: (context, game, _) {
                                final isPrimary = game.currentDifficulty ==
                                    DifficultyLevel.primary;
                                return Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => game.setDifficulty(
                                            DifficultyLevel.primary),
                                        child: AnimatedScale(
                                          scale: isPrimary ? 1.05 : 1.0,
                                          duration:
                                              const Duration(milliseconds: 200),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                color: isPrimary
                                                    ? Colors.amber
                                                    : Colors.transparent,
                                                width: 3,
                                              ),
                                              boxShadow: [
                                                if (isPrimary)
                                                  BoxShadow(
                                                    color: Colors.amber
                                                        .withValues(alpha: 0.5),
                                                    blurRadius: 12,
                                                    spreadRadius: 2,
                                                  ),
                                              ],
                                            ),
                                            child: Image.asset(
                                              'assets/images/ui/nivel_primaria.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => game.setDifficulty(
                                            DifficultyLevel.secondary),
                                        child: AnimatedScale(
                                          scale: !isPrimary ? 1.05 : 1.0,
                                          duration:
                                              const Duration(milliseconds: 200),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                color: !isPrimary
                                                    ? Colors.amber
                                                    : Colors.transparent,
                                                width: 3,
                                              ),
                                              boxShadow: [
                                                if (!isPrimary)
                                                  BoxShadow(
                                                    color: Colors.amber
                                                        .withValues(alpha: 0.5),
                                                    blurRadius: 12,
                                                    spreadRadius: 2,
                                                  ),
                                              ],
                                            ),
                                            child: Image.asset(
                                              'assets/images/ui/nivel_secundaria.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 20),
                            _AnimatedPlayButton(
                              onPressed: () => _navigateToInstructions(context),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D2314),
                    border: Border(
                        top:
                            BorderSide(color: Colors.amber.shade800, width: 3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const _NavBarItem(
                          icon: Icons.home, label: 'Inicio', isActive: true),
                      const _NavBarItem(
                          icon: Icons.emoji_events,
                          label: 'Logros',
                          isActive: false),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E5A27),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.amber, width: 2),
                        ),
                        child: const Icon(Icons.explore,
                            color: Colors.amber, size: 24),
                      ),
                      const _NavBarItem(
                          icon: Icons.person, label: 'Perfil', isActive: false),
                      const _NavBarItem(
                          icon: Icons.settings,
                          label: 'Ajustes',
                          isActive: false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedPlayButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _AnimatedPlayButton({required this.onPressed});

  @override
  State<_AnimatedPlayButton> createState() => _AnimatedPlayButtonState();
}

class _AnimatedPlayButtonState extends State<_AnimatedPlayButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.90).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Image.asset(
            'assets/images/ui/boton_jugar.png',
            height: 75,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return ElevatedButton(
                onPressed: widget.onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('▶ JUGAR',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopBadge extends StatelessWidget {
  final String iconAsset;
  final IconData fallbackIcon;
  final String label;
  final Color color;

  const _TopBadge({
    required this.iconAsset,
    required this.fallbackIcon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Row(
        children: [
          Image.asset(
            iconAsset,
            height: 18,
            width: 18,
            errorBuilder: (_, __, ___) =>
                Icon(fallbackIcon, color: color, size: 16),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.amber : Colors.white70, size: 20),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.amber : Colors.white70,
            fontSize: 9,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

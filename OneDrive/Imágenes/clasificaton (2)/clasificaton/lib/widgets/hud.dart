import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class Hud extends StatelessWidget {
  const Hud({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, child) {
        final state = game.state;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Vidas (Iconos personalizados de corazón/vida)
              Row(
                children: List.generate(3, (index) {
                  bool hasLife = index < state.lives;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: Opacity(
                      opacity: hasLife ? 1.0 : 0.3,
                      child: Image.asset(
                        'assets/images/ui/icono_vida.png',
                        height: 28,
                        width: 28,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.favorite,
                          color: hasLife ? Colors.red : Colors.grey,
                          size: 26,
                        ),
                      ),
                    ),
                  );
                }),
              ),

              // Contador de Monedas oficiales (eco_coin.png) con puntaje actual
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.amber, width: 2),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/ui/eco_coin.png',
                      height: 22,
                      width: 22,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.eco, color: Colors.amber, size: 20),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${state.score}', // Muestra los puntos/monedas ganadas
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

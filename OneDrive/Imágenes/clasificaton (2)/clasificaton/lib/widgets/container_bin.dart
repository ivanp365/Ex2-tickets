import 'package:flutter/material.dart';

class ContainerBin extends StatelessWidget {
  final String containerId;
  final String label;
  final bool isHovered;
  final bool isShaking;
  final Function(Object) onAccept;

  const ContainerBin({
    super.key,
    required this.containerId,
    required this.label,
    required this.isHovered,
    required this.isShaking,
    required this.onAccept,
  });

  String _getAssetPath() {
    switch (containerId) {
      case 'blanco':
        return 'assets/images/ui/contenedor_blanco.png';
      case 'verde':
        return 'assets/images/ui/contenedor_verde.png';
      case 'rojo':
        return 'assets/images/ui/contenedor_rojo.png';
      case 'negro':
        return 'assets/images/ui/contenedor_negro.png';
      default:
        return 'assets/images/ui/contenedor_blanco.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final binWidth = size.width * 0.22;

    return DragTarget<Object>(
      onAccept: onAccept,
      builder: (context, candidateData, rejectedData) {
        // Determinamos si hay un residuo pasando por encima en este instante
        final bool isBeingHovered = candidateData.isNotEmpty || isHovered;

        return AnimatedScale(
          // Se expande con animación suave cuando el usuario arrastra el residuo encima
          scale: isBeingHovered ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: binWidth,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                if (isBeingHovered)
                  BoxShadow(
                    color: Colors.amber.withOpacity(0.8),
                    blurRadius: 15,
                    spreadRadius: 4,
                  ),
              ],
            ),
            child: Image.asset(
              _getAssetPath(),
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.brown.shade800,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

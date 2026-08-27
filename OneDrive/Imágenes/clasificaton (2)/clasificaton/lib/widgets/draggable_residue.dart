import 'package:flutter/material.dart';
import '../models/residue.dart';

class DraggableResidue extends StatelessWidget {
  final Residue residue;
  final bool isVisible;

  const DraggableResidue({
    super.key,
    required this.residue,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) {
      return const SizedBox(width: 80, height: 80);
    }

    // El widget que se arrastra con animación integrada
    return Draggable<Residue>(
      data: residue,
      // Lo que se muestra mientras se está arrastrando con el dedo/cursor
      feedback: Material(
        color: Colors.transparent,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.8, end: 1.1),
          duration: const Duration(milliseconds: 300),
          curve: Curves.elasticOut,
          builder: (context, scale, child) {
            return Transform.scale(
              scale: scale,
              child: _buildResidueContent(isDragging: true),
            );
          },
        ),
      ),
      // Lo que queda en el origen mientras se arrastra
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildResidueContent(isDragging: false),
      ),
      // El widget normal estático en pantalla
      child: _buildResidueContent(isDragging: false),
    );
  }

  Widget _buildResidueContent({required bool isDragging}) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: isDragging ? Colors.amber.withOpacity(0.2) : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          residue.emoji,
          style: TextStyle(
            fontSize: 50,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:math';
import 'package:flutter/material.dart';

/// Particulas de estrellas que aparecen al acertar.
class ParticleEffect extends StatefulWidget {
  final bool active;
  final Color color;

  const ParticleEffect({
    super.key,
    required this.active,
    this.color = Colors.amber,
  });

  @override
  State<ParticleEffect> createState() => _ParticleEffectState();
}

class _ParticleEffectState extends State<ParticleEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _controller.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(covariant ParticleEffect oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) {
      _particles.clear();
      for (int i = 0; i < 12; i++) {
        _particles.add(_Particle(
          x: _random.nextDouble() * 100 - 50,
          y: _random.nextDouble() * -80 - 20,
          size: _random.nextDouble() * 8 + 4,
          speed: _random.nextDouble() * 60 + 40,
          angle: _random.nextDouble() * pi * 2,
        ));
      }
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.active) return const SizedBox.shrink();

    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: _particles.map((p) {
          final progress = _controller.value;
          final dx = p.x + cos(p.angle) * p.speed * progress;
          final dy = p.y + sin(p.angle) * p.speed * progress + 30 * progress * progress;
          final opacity = 1.0 - progress;

          return Positioned(
            left: 60 + dx - p.size / 2,
            top: 60 + dy - p.size / 2,
            child: Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: Icon(
                Icons.star,
                color: widget.color,
                size: p.size,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Particle {
  final double x;
  final double y;
  final double size;
  final double speed;
  final double angle;

  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.angle,
  });
}

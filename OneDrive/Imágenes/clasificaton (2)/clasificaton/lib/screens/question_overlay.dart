import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/audio_service.dart';

class QuestionOverlay extends StatefulWidget {
  final Question question;
  final ValueChanged<bool> onAnswer;

  const QuestionOverlay({
    super.key,
    required this.question,
    required this.onAnswer,
  });

  @override
  State<QuestionOverlay> createState() => _QuestionOverlayState();
}

class _QuestionOverlayState extends State<QuestionOverlay> {
  int? _selectedIndex;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    AudioService.playButton();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.height < 700;

    return Container(
      color: Colors.black.withValues(alpha: 0.75),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: AspectRatio(
              aspectRatio: 0.72,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/ui/recuadro_pregunta.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final h = constraints.maxHeight;

                    return Stack(
                      children: [
                        // 1. TEXTO DE LA PREGUNTA (Movido a la izquierda para centrar visualmente)
                        Positioned(
                          top: h * 0.285,
                          height: h * 0.12,
                          left: w *
                              0.21, // <--- Más a la izquierda para balancear el bombillo
                          right: w * 0.08,
                          child: Center(
                            child: Text(
                              widget.question.text,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmall ? 13 : 15,
                                color: const Color(0xFF3B2414),
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ),

                        // 2. GRID 2x2 DE OPCIONES
                        Positioned(
                          top: h * 0.44,
                          height: h * 0.19,
                          left: w * 0.03,
                          right: w * 0.06,
                          child: Column(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: _OptionButton(
                                        text: widget.question.options[0],
                                        index: 0,
                                        selectedIndex: _selectedIndex,
                                        correctIndex:
                                            widget.question.correctIndex,
                                        showResult: _showResult,
                                        onTap: () => _handleSelection(0),
                                      ),
                                    ),
                                    SizedBox(width: w * 0.01),
                                    Expanded(
                                      child: _OptionButton(
                                        text: widget.question.options[1],
                                        index: 1,
                                        selectedIndex: _selectedIndex,
                                        correctIndex:
                                            widget.question.correctIndex,
                                        showResult: _showResult,
                                        onTap: () => _handleSelection(1),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: _OptionButton(
                                        text: widget.question.options[2],
                                        index: 2,
                                        selectedIndex: _selectedIndex,
                                        correctIndex:
                                            widget.question.correctIndex,
                                        showResult: _showResult,
                                        onTap: () => _handleSelection(2),
                                      ),
                                    ),
                                    SizedBox(width: w * 0.01),
                                    Expanded(
                                      child: _OptionButton(
                                        text: widget.question.options[3],
                                        index: 3,
                                        selectedIndex: _selectedIndex,
                                        correctIndex:
                                            widget.question.correctIndex,
                                        showResult: _showResult,
                                        onTap: () => _handleSelection(3),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // 3. EXPLICACIÓN
                        if (_showResult)
                          Positioned(
                            top: h * 0.655,
                            height: h * 0.15,
                            left: w * 0.24,
                            right: w * 0.08,
                            child: Padding(
                              padding: EdgeInsets.only(top: h * 0.045),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _selectedIndex ==
                                            widget.question.correctIndex
                                        ? '✅ ¡CORRECTO! ✅'
                                        : '❌ ¡INCORRECTO! ❌',
                                    style: TextStyle(
                                      color: _selectedIndex ==
                                              widget.question.correctIndex
                                          ? Colors.green.shade800
                                          : Colors.red.shade800,
                                      fontWeight: FontWeight.w900,
                                      fontSize: isSmall ? 13 : 15,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0),
                                        child: Text(
                                          widget.question.explanation,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: isSmall ? 11 : 13,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF3B2414),
                                            height: 1.1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        // 4. BOTÓN "CONFIRMAR" INVISIBLE
                        Positioned(
                          bottom: h * 0.045,
                          left: w * 0.25,
                          right: w * 0.25,
                          height: h * 0.09,
                          child: GestureDetector(
                            onTap:
                                _selectedIndex == null ? null : _handleConfirm,
                            child: Container(
                              color: Colors.transparent,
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
        ),
      ),
    );
  }

  void _handleSelection(int index) {
    if (!_showResult) {
      AudioService.playButton();
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  void _handleConfirm() {
    AudioService.playButton();
    if (!_showResult) {
      final isCorrect = _selectedIndex == widget.question.correctIndex;
      if (isCorrect) {
        AudioService.playCorrect();
        widget.onAnswer(true);
      } else {
        AudioService.playIncorrect();
        setState(() {
          _showResult = true;
        });
      }
    } else {
      final isCorrect = _selectedIndex == widget.question.correctIndex;
      widget.onAnswer(isCorrect);
    }
  }
}

class _OptionButton extends StatelessWidget {
  final String text;
  final int index;
  final int? selectedIndex;
  final int correctIndex;
  final bool showResult;
  final VoidCallback onTap;

  const _OptionButton({
    required this.text,
    required this.index,
    required this.selectedIndex,
    required this.correctIndex,
    required this.showResult,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedIndex == index;
    final isCorrect = index == correctIndex;

    Color bgColor = Colors.transparent;
    Color textColor = const Color(0xFF4A2E12);

    if (showResult) {
      if (isCorrect) {
        bgColor = Colors.green.shade400.withValues(alpha: 0.50);
        textColor = Colors.green.shade900;
      } else if (isSelected && !isCorrect) {
        bgColor = Colors.red.shade400.withValues(alpha: 0.50);
        textColor = Colors.red.shade900;
      }
    } else if (isSelected) {
      bgColor = Colors.amber.shade400.withValues(alpha: 0.55);
      textColor = const Color(0xFF5C3810);
    }

    final bool isLeftColumn = (index == 0 || index == 2);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return GestureDetector(
          onTap: onTap,
          child: Container(
            color: Colors.transparent,
            child: Stack(
              children: [
                // CAJA DE COLOR (Con bordes redondos, levantada un poco y cortada a la derecha)
                Positioned(
                  top: h *
                      0.10, // <--- Subido para que no se caiga del borde inferior
                  bottom: h *
                      0.16, // <--- Subido para que no se caiga del borde inferior
                  left: isLeftColumn
                      ? w * 0.35
                      : w * 0.28, // Para esquivar el círculo
                  right: isLeftColumn
                      ? w * 0.03
                      : w *
                          0.18, // <--- w*0.18 corta B y D fuertemente por la derecha
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(
                          16), // <--- Borde redondeado suave
                    ),
                  ),
                ),

                // TEXTO DE LA OPCIÓN (Centrado y alineado con la caja)
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: isLeftColumn ? w * 0.38 : w * 0.30,
                        right: isLeftColumn ? w * 0.03 : w * 0.18,
                        bottom:
                            h * 0.06, // Para subir el texto junto con la caja
                      ),
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          height: 1.1,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

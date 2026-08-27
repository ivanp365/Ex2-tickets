import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static final AudioPlayer _ambientPlayer = AudioPlayer();

  static Future<void> playCorrect() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/correct.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio correcto: $e');
    }
  }

  static Future<void> playIncorrect() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/incorrect.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio incorrecto: $e');
    }
  }

  // Sonido para escoger nivel (primaria/secundaria) y cuando el residuo pasa por los contenedores
  static Future<void> playSelect() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/select.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio de selección: $e');
    }
  }

  // Sonido para botones (Jugar, Instrucciones, Flecha atrás, Continuar)
  static Future<void> playButton() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/button.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio de botón: $e');
    }
  }

  static Future<void> playResults() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/results.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio de resultados: $e');
    }
  }

  // Música de fondo en loop (inicia desde la selección de nivel / instrucciones)
  static Future<void> startAmbient() async {
    try {
      _ambientPlayer.setReleaseMode(ReleaseMode.loop);
      await _ambientPlayer.play(AssetSource('audio/ambient.mp3'));
    } catch (e) {
      debugPrint('Error al reproducir audio ambiente: $e');
    }
  }

  static Future<void> stopAmbient() async {
    try {
      await _ambientPlayer.stop();
    } catch (e) {
      debugPrint('Error al detener audio ambiente: $e');
    }
  }
}

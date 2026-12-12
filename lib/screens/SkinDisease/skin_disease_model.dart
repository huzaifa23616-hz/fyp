import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_litert/flutter_litert.dart';

class ScanAnalysisException implements Exception {
  const ScanAnalysisException(this.message);

  final String message;
}

class SkinDiseaseModel {
  static const _asset = 'assets/models/skin_nova_3class_final.tflite';
  static const _size = 224;

  Future<List<double>> predict(Uint8List photo) async {
    final assets = await AssetManifest.loadFromAssetBundle(rootBundle);
    if (!assets.listAssets().contains(_asset)) {
      throw const ScanAnalysisException(
        'The trained model is missing from this build.',
      );
    }

    final modelBytes = await rootBundle.load(_asset);
    final input = await _imageToRgb(photo);
    final model = await CompiledModel.fromBufferWithConfigAsync(
      modelBytes.buffer.asUint8List(
        modelBytes.offsetInBytes,
        modelBytes.lengthInBytes,
      ),
      config: const CompiledModelConfig.auto(),
    );

    try {
      final outputs = await model.runAsync([input]);
      if (outputs.length != 1 || outputs.single.length != 3) {
        throw const ScanAnalysisException(
          'The bundled model does not match the three-class scan.',
        );
      }

      final scores = outputs.single;
      if (scores.any((score) => !score.isFinite || score < 0 || score > 1) ||
          (scores.reduce((a, b) => a + b) - 1).abs() > 0.01) {
        throw const ScanAnalysisException(
          'The model returned invalid prediction scores.',
        );
      }
      return scores.toList();
    } finally {
      model.close();
    }
  }

  Future<Float32List> _imageToRgb(Uint8List photo) async {
    final codec = await ui.instantiateImageCodec(
      photo,
      targetWidth: _size,
      targetHeight: _size,
    );
    try {
      final frame = await codec.getNextFrame();
      try {
        final pixels = await frame.image.toByteData(
          format: ui.ImageByteFormat.rawStraightRgba,
        );
        if (pixels == null ||
            frame.image.width != _size ||
            frame.image.height != _size) {
          throw const ScanAnalysisException('The photo could not be resized.');
        }

        // The exported graph already rescales raw RGB values for MobileNetV2.
        final rgb = Float32List(_size * _size * 3);
        for (var pixel = 0; pixel < _size * _size; pixel++) {
          final rgbaOffset = pixel * 4;
          final rgbOffset = pixel * 3;
          rgb[rgbOffset] = pixels.getUint8(rgbaOffset).toDouble();
          rgb[rgbOffset + 1] = pixels.getUint8(rgbaOffset + 1).toDouble();
          rgb[rgbOffset + 2] = pixels.getUint8(rgbaOffset + 2).toDouble();
        }
        return rgb;
      } finally {
        frame.image.dispose();
      }
    } finally {
      codec.dispose();
    }
  }
}

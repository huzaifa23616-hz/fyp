import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skin_disease/screens/SkinDisease/skin_disease_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'reports a missing trained model without producing a prediction',
    () async {
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMessageHandler('flutter/assets', (_) async {
        return const StandardMessageCodec().encodeMessage(<String, Object?>{});
      });
      addTearDown(() {
        messenger.setMockMessageHandler('flutter/assets', null);
        rootBundle.evict('AssetManifest.bin');
      });

      await expectLater(
        SkinDiseaseModel().predict(Uint8List(0)),
        throwsA(
          isA<ScanAnalysisException>().having(
            (error) => error.message,
            'message',
            contains('trained model is missing'),
          ),
        ),
      );
    },
  );
}

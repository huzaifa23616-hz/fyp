// lib/screens/disease_analysis_loading.dart
//
// Runs the model analysis through DetectionService, shows progress,
// handles errors, then replaces the scan flow with the Results screen.

import 'package:flutter/material.dart';

import 'disease_detection_common.dart';
import 'disease_detection_results.dart';
import 'skin_disease_model.dart';

class DiseaseAnalysisLoading extends StatefulWidget {
  final String? imagePath;
  final String bodyArea;

  const DiseaseAnalysisLoading({
    super.key,
    required this.imagePath,
    required this.bodyArea,
  });

  @override
  State<DiseaseAnalysisLoading> createState() => _DiseaseAnalysisLoadingState();
}

class _DiseaseAnalysisLoadingState extends State<DiseaseAnalysisLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  String? _error;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _run();
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    setState(() => _error = null);

    try {
      final service = DetectionService.instance;
      final record = await service.analyzeImage(
        imagePath: widget.imagePath,
        bodyArea: widget.bodyArea,
      );
      if (!mounted) return; // user cancelled

      await service.saveScan(record);
      if (!mounted) return;

      // Replace the whole scan flow so Back from Results returns to the dashboard.
      Navigator.of(context).pushAndRemoveUntil(
        ddRoute(DiseaseDetectionResults(record: record), 'results'),
        (route) => !ddIsModuleRoute(route),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error is ScanAnalysisException
            ? error.message
            : 'The model could not analyze this photo. Try a different photo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Analyzing'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _error != null ? _buildError() : _buildLoading(),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 220,
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _pulse,
                builder: (context, _) {
                  final t = _pulse.value;
                  return Container(
                    width: 170 + 50 * t,
                    height: 170 + 50 * t,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: DDColors.primary.withOpacity(
                        0.16 * (1 - t) + 0.04,
                      ),
                    ),
                  );
                },
              ),
              Container(
                width: 156,
                height: 156,
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: DDColors.gradient,
                ),
                child: ClipOval(
                  child: ScanThumb(
                    imagePath: widget.imagePath,
                    width: 146,
                    height: 146,
                    radius: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Analyzing your image',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: DDColors.textDark,
          ),
        ),
        const SizedBox(height: 10),
        const LinearProgressIndicator(
          color: DDColors.primary,
          backgroundColor: DDColors.primaryLight,
        ),
        const SizedBox(height: 28),
        const Text(
          'The model is analyzing your photo on this device.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.5, color: DDColors.textMuted),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }

  Widget _buildError() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: DDColors.danger.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.error_outline_rounded,
            size: 48,
            color: DDColors.danger,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Analysis failed',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: DDColors.textDark,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          _error!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            height: 1.45,
            color: DDColors.textMuted,
          ),
        ),
        const SizedBox(height: 28),
        DDPrimaryButton(
          label: 'Try Again',
          icon: Icons.refresh_rounded,
          onPressed: _run,
        ),
        const SizedBox(height: 10),
        DDOutlineButton(
          label: 'Go Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

// lib/screens/scan_guidelines.dart

import 'package:flutter/material.dart';

import 'disease_detection_common.dart';
import 'skin_image_upload.dart';
import 'medical_disclaimer.dart';

class ScanGuidelines extends StatelessWidget {
  const ScanGuidelines({super.key});

  static const List<_Tip> _tips = [
    _Tip(
      Icons.wb_sunny_rounded,
      'Use good lighting',
      'Take the photo in bright, natural light. Avoid harsh shadows and strong flash.',
    ),
    _Tip(
      Icons.center_focus_strong_rounded,
      'Keep it in focus',
      'Hold your phone steady and tap the screen so the skin area is sharp and clear.',
    ),
    _Tip(
      Icons.straighten_rounded,
      'Right distance',
      'Stay about 10–15 cm away so the affected area fills most of the frame.',
    ),
    _Tip(
      Icons.crop_free_rounded,
      'One area at a time',
      'Capture a single affected area per scan for the most useful estimate.',
    ),
    _Tip(
      Icons.cleaning_services_rounded,
      'Clean, bare skin',
      'Remove makeup, creams, jewelry or clothing covering the area before taking the photo.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Scan Guidelines'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          DDCard(
            color: DDColors.primaryLight,
            child: Row(
              children: [
                const Icon(
                  Icons.auto_awesome_rounded,
                  color: DDColors.primary,
                  size: 32,
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'A clear photo helps the AI give a more reliable estimate. Follow these quick tips before you scan.',
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: DDColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('For the best results'),
          ..._tips.asMap().entries.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _TipCard(index: e.key + 1, tip: e.value),
            ),
          ),
          const SizedBox(height: 8),
          const DDCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Do',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: DDColors.success,
                  ),
                ),
                SizedBox(height: 10),
                BulletList(
                  items: [
                    'Use a recent, unedited photo',
                    'Show the whole affected area clearly',
                    'Retake the photo if it looks blurry',
                  ],
                  color: DDColors.success,
                ),
                SizedBox(height: 6),
                Text(
                  'Avoid',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: DDColors.danger,
                  ),
                ),
                SizedBox(height: 10),
                BulletList(
                  items: [
                    'Filters, beauty modes or heavy editing',
                    'Blurry, dark or very distant photos',
                    'Photos with multiple people or faces in the background',
                  ],
                  icon: Icons.cancel_rounded,
                  color: DDColors.danger,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const DDCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline_rounded, color: DDColors.primary),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Photos are stored locally and analyzed on your device.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: DDColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const DisclaimerBanner(),
        ],
      ),
      bottomNavigationBar: DDBottomBar(
        child: DDPrimaryButton(
          label: 'I Understand, Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: () => MedicalDisclaimerScreen.open(
            context,
            nextScreen: const SkinImageUpload(),
            routeBuilder: (screen) => ddRoute(screen, 'upload'),
          ),
        ),
      ),
    );
  }
}

class _Tip {
  final IconData icon;
  final String title;
  final String description;
  const _Tip(this.icon, this.title, this.description);
}

class _TipCard extends StatelessWidget {
  final int index;
  final _Tip tip;
  const _TipCard({required this.index, required this.tip});

  @override
  Widget build(BuildContext context) {
    return DDCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: DDColors.primaryLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(tip.icon, color: DDColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$index. ${tip.title}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: DDColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip.description,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: DDColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

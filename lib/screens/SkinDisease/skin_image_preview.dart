// lib/screens/skin_image_preview.dart

import 'package:flutter/material.dart';

import 'disease_analysis_loading.dart';
import 'disease_detection_common.dart';

class SkinImagePreview extends StatefulWidget {
  final String imagePath;
  final String fileName;
  final String bodyArea;

  const SkinImagePreview({
    super.key,
    required this.imagePath,
    required this.fileName,
    required this.bodyArea,
  });

  @override
  State<SkinImagePreview> createState() => _SkinImagePreviewState();
}

class _SkinImagePreviewState extends State<SkinImagePreview> {
  bool _confirmed = false;

  void _analyze() {
    Navigator.push(
      context,
      ddRoute(
        DiseaseAnalysisLoading(
          imagePath: widget.imagePath,
          bodyArea: widget.bodyArea,
        ),
        'loading',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Review Image'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          DDCard(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 4 / 5,
                    child: InteractiveViewer(
                      minScale: 1,
                      maxScale: 4,
                      child: ScanThumb(
                        imagePath: widget.imagePath,
                        height: double.infinity,
                        width: double.infinity,
                        radius: 0,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.pinch_rounded,
                      size: 16,
                      color: DDColors.textMuted,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Pinch to zoom and check image clarity',
                      style: TextStyle(fontSize: 12, color: DDColors.textMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DDCard(
            child: Column(
              children: [
                _InfoRow(
                  icon: Icons.accessibility_new_rounded,
                  label: 'Body area',
                  value: widget.bodyArea,
                ),
                const Divider(height: 22),
                _InfoRow(
                  icon: Icons.insert_drive_file_outlined,
                  label: 'File',
                  value: widget.fileName,
                ),
                const Divider(height: 22),
                _InfoRow(
                  icon: Icons.source_rounded,
                  label: 'Source',
                  value: 'Device photo',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DDCard(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: CheckboxListTile(
              value: _confirmed,
              onChanged: (v) => setState(() => _confirmed = v ?? false),
              activeColor: DDColors.primary,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              title: const Text(
                'This photo shows the skin area I want analyzed. I understand the result is an AI estimate and not a medical diagnosis.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: DDColors.textDark,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: DDBottomBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DDPrimaryButton(
              label: 'Analyze Image',
              icon: Icons.auto_awesome_rounded,
              onPressed: _confirmed ? _analyze : null,
            ),
            const SizedBox(height: 10),
            DDOutlineButton(
              label: 'Retake / Choose Another',
              icon: Icons.refresh_rounded,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: DDColors.primary),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(color: DDColors.textMuted, fontSize: 13.5),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: DDColors.textDark,
              fontSize: 13.5,
            ),
          ),
        ),
      ],
    );
  }
}

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'disease_detection_common.dart';
import 'skin_image_preview.dart';

class SkinImageUpload extends StatefulWidget {
  const SkinImageUpload({super.key});

  @override
  State<SkinImageUpload> createState() => _SkinImageUploadState();
}

class _SkinImageUploadState extends State<SkinImageUpload> {
  final ImagePicker _picker = ImagePicker();

  String _bodyArea = DetectionData.bodyAreas.first;
  bool _busy = false;

  Future<void> _pick(ImageSource source) async {
    if (_busy) return;

    setState(() => _busy = true);

    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (!mounted) return;

      if (file != null) {
        final bytes = await file.readAsBytes();
        if (!mounted) return;
        final photos = Hive.box<Uint8List>('skin_images');
        final key = 'photo-${DateTime.now().microsecondsSinceEpoch}';
        await photos.put(key, bytes);
        if (!mounted) {
          await photos.delete(key);
          return;
        }
        await Navigator.push(
          context,
          ddRoute(
            SkinImagePreview(
              imagePath: key,
              fileName: file.name,
              bodyArea: _bodyArea,
            ),
            'preview',
          ),
        );
        final scans = await DetectionService.instance.getHistory();
        if (!scans.any((scan) => scan.imagePath == key)) {
          await photos.delete(key);
        }
      }
    } catch (_) {
      if (mounted) {
        ddSnack(
          context,
          source == ImageSource.camera
              ? 'Could not open the camera. Please check permissions.'
              : 'Could not open the gallery. Please check permissions.',
          error: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Add Skin Image'),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            children: [
              const SectionTitle('1. Select the body area'),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: DetectionData.bodyAreas.map((area) {
                  final selected = area == _bodyArea;

                  return ChoiceChip(
                    label: Text(area),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: DDColors.primary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : DDColors.textDark,
                    ),
                    side: BorderSide(
                      color: selected
                          ? DDColors.primary
                          : DDColors.primary.withOpacity(0.25),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    onSelected: (_) {
                      setState(() => _bodyArea = area);
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 26),

              const SectionTitle('2. Choose how to add your photo'),

              _SourceCard(
                icon: Icons.photo_camera_rounded,
                title: 'Take a Photo',
                subtitle: 'Use your camera to capture an image',
                filled: true,
                onTap: () => _pick(ImageSource.camera),
              ),

              const SizedBox(height: 14),

              _SourceCard(
                icon: Icons.photo_library_rounded,
                title: 'Upload from Gallery',
                subtitle: 'Pick an existing photo from your device',
                filled: false,
                onTap: () => _pick(ImageSource.gallery),
              ),

              const SizedBox(height: 14),

              const DisclaimerBanner(
                text:
                    'The model compares photos with three supported classes: acne, psoriasis, and nevus. A scan result cannot diagnose a skin condition.',
              ),
            ],
          ),

          if (_busy)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.25),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool filled;
  final VoidCallback onTap;

  const _SourceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : DDColors.textDark;
    final sub = filled ? Colors.white70 : DDColors.textMuted;

    return Container(
      decoration: BoxDecoration(
        gradient: filled ? DDColors.gradient : null,
        color: filled ? null : Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: DDColors.primary.withOpacity(filled ? 0.3 : 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: filled
                        ? Colors.white.withOpacity(0.2)
                        : DDColors.primaryLight,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: filled ? Colors.white : DDColors.primary,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: fg,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: sub,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(Icons.chevron_right_rounded, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

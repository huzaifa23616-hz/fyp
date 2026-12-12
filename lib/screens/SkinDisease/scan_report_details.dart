// lib/screens/scan_report_details.dart

import 'package:flutter/material.dart';

import 'disease_care_guidance.dart';
import 'disease_detection_common.dart';
import 'disease_information.dart';

class ScanReportDetails extends StatelessWidget {
  final ScanRecord record;

  const ScanReportDetails({super.key, required this.record});

  Future<void> _delete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete this report?'),
        content: const Text(
          'This scan will be permanently removed from your history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: DDColors.danger),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;

    try {
      await DetectionService.instance.deleteScan(record.id);
      if (context.mounted) Navigator.of(context).pop('deleted');
    } catch (_) {
      if (context.mounted) {
        ddSnack(
          context,
          'Could not delete this scan. Please try again.',
          error: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = record.condition;
    final conf = record.confidence;

    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Scan Report'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          // Report header
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: DDColors.gradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.description_rounded,
                  color: Colors.white,
                  size: 30,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Report ${record.id}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${formatDate(record.date)} • ${formatTime(record.date)}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ScanThumb(
            imagePath: record.imagePath,
            width: double.infinity,
            height: 200,
            radius: 22,
          ),
          const SizedBox(height: 16),

          // Summary
          DDCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI-ESTIMATED CONDITION',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: DDColors.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        c.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: DDColors.textDark,
                        ),
                      ),
                    ),
                    ConfidenceRing(value: conf, size: 64),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  confidenceLabel(conf),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: confidenceColor(conf),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Alternatives
          if (record.alternatives.isNotEmpty) ...[
            const SectionTitle('Other possibilities'),
            DDCard(
              child: Column(
                children: record.alternatives
                    .map(
                      (p) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.circle,
                              size: 8,
                              color: DDColors.primary,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: DDColors.textDark,
                                ),
                              ),
                            ),
                            Text(
                              percent(p.confidence),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: DDColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Scan details
          const SectionTitle('Scan details'),
          DDCard(
            child: Column(
              children: [
                _DetailRow('Report ID', record.id),
                const Divider(height: 20),
                _DetailRow('Body area', record.bodyArea),
                const Divider(height: 20),
                _DetailRow('Date', formatDate(record.date)),
                const Divider(height: 20),
                _DetailRow('Time', formatTime(record.date)),
                const Divider(height: 20),
                _DetailRow('Model', record.modelVersion),
                const Divider(height: 20),
                _DetailRow(
                  'Image',
                  (record.imagePath == null || record.imagePath!.isEmpty)
                      ? 'Unavailable'
                      : 'Device photo',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const DisclaimerBanner(),
          const SizedBox(height: 22),

          // Actions
          DDPrimaryButton(
            label: 'Condition Information',
            icon: Icons.menu_book_rounded,
            onPressed: () => Navigator.push(
              context,
              ddRoute(DiseaseInformation(disease: c), 'info'),
            ),
          ),
          const SizedBox(height: 12),
          DDOutlineButton(
            label: 'General Care Guidance',
            icon: Icons.spa_rounded,
            onPressed: () => Navigator.push(
              context,
              ddRoute(DiseaseCareGuidance(disease: c), 'care'),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DDOutlineButton(
                  label: 'Share',
                  icon: Icons.share_rounded,
                  onPressed: () => ddSnack(
                    context,
                    'Sharing will be available after backend integration.',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DDOutlineButton(
                  label: 'Export PDF',
                  icon: Icons.picture_as_pdf_rounded,
                  onPressed: () => ddSnack(
                    context,
                    'PDF export will be available after backend integration.',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DDOutlineButton(
            label: 'Delete Report',
            icon: Icons.delete_outline_rounded,
            color: DDColors.danger,
            onPressed: () => _delete(context),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(color: DDColors.textMuted, fontSize: 13.5),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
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

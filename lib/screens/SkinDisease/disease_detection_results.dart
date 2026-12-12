// lib/screens/disease_detection_results.dart

import 'package:flutter/material.dart';

import 'disease_care_guidance.dart';
import 'disease_detection_common.dart';
import 'disease_information.dart';
import 'scan_report_details.dart';

class DiseaseDetectionResults extends StatelessWidget {
  final ScanRecord record;

  const DiseaseDetectionResults({super.key, required this.record});

  Future<void> _openReport(BuildContext context) async {
    final result = await Navigator.push(
      context,
      ddRoute(ScanReportDetails(record: record), 'report'),
    );
    // The report screen returns 'deleted' if the user removed this scan.
    if (result == 'deleted' && context.mounted) {
      ddPopToDashboard(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = record.condition;
    final conf = record.confidence;
    final color = confidenceColor(conf);

    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar(
        'Scan Results',
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => ddPopToDashboard(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Stack(
            children: [
              ScanThumb(
                imagePath: record.imagePath,
                width: double.infinity,
                height: 200,
                radius: 24,
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.white,
                        size: 14,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'AI ESTIMATE • NOT A DIAGNOSIS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DDCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'POSSIBLE CONDITION (AI ESTIMATE)',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: DDColors.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  c.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: DDColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  c.category,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: DDColors.textMuted,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    ConfidenceRing(value: conf, size: 92),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            confidenceLabel(conf),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: color,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'This score reflects the model?s choice among its three supported classes.',
                            style: TextStyle(
                              fontSize: 12.5,
                              height: 1.4,
                              color: DDColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (conf < 0.7) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: DDColors.warning.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.lightbulb_outline_rounded,
                          size: 18,
                          color: DDColors.warning,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'The confidence is lower than usual. Consider retaking the photo in better light or speaking with a healthcare professional.',
                            style: TextStyle(
                              fontSize: 12.5,
                              height: 1.4,
                              color: DDColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (record.alternatives.isNotEmpty)
            DDCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Other possibilities',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: DDColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...record.alternatives.map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  p.name,
                                  style: const TextStyle(
                                    fontSize: 13.5,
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
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: p.confidence,
                              minHeight: 7,
                              backgroundColor: DDColors.primaryLight,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                DDColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          const DisclaimerBanner(),
          const SizedBox(height: 22),
          DDPrimaryButton(
            label: 'Learn About This Condition',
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
          DDOutlineButton(
            label: 'View Full Scan Report',
            icon: Icons.description_rounded,
            onPressed: () => _openReport(context),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => ddPopToDashboard(context),
            child: const Text('Back to Dashboard'),
          ),
        ],
      ),
    );
  }
}

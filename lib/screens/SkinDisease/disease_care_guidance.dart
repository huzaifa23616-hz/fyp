// lib/screens/disease_care_guidance.dart
//
// General, non-prescriptive self-care information only.
// No medications, doses or treatment plans are provided.

import 'package:flutter/material.dart';

import 'disease_detection_common.dart';

class DiseaseCareGuidance extends StatefulWidget {
  final DiseaseInfo disease;

  const DiseaseCareGuidance({super.key, required this.disease});

  @override
  State<DiseaseCareGuidance> createState() => _DiseaseCareGuidanceState();
}

class _DiseaseCareGuidanceState extends State<DiseaseCareGuidance> {
  // Local-only checklist state. Persist to Firebase/DB later if desired.
  final Set<int> _done = {};

  @override
  Widget build(BuildContext context) {
    final d = widget.disease;
    final total = d.careTips.length;
    final progress = total == 0 ? 0.0 : _done.length / total;

    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Care Guidance'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          DDCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: DDColors.primaryLight,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(d.icon, color: DDColors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'General care for',
                            style: TextStyle(
                              fontSize: 12,
                              color: DDColors.textMuted,
                            ),
                          ),
                          Text(
                            d.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: DDColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: DDColors.primaryLight,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            DDColors.success,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${_done.length}/$total',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: DDColors.textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Daily care checklist'),
          ...List.generate(total, (i) {
            final checked = _done.contains(i);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DDCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: CheckboxListTile(
                  value: checked,
                  activeColor: DDColors.success,
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  onChanged: (v) => setState(() {
                    if (v == true) {
                      _done.add(i);
                    } else {
                      _done.remove(i);
                    }
                  }),
                  title: Text(
                    d.careTips[i],
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: checked ? DDColors.textMuted : DDColors.textDark,
                      decoration:
                          checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          const SectionTitle('Things to avoid'),
          DDCard(
            child: BulletList(
              items: d.avoid,
              icon: Icons.cancel_rounded,
              color: DDColors.danger,
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Seek professional advice if'),
          DDCard(
            color: DDColors.danger.withOpacity(0.06),
            child: BulletList(
              items: d.seeDoctorIf,
              icon: Icons.medical_services_rounded,
              color: DDColors.danger,
            ),
          ),
          const SizedBox(height: 20),
          const DisclaimerBanner(
            text:
                'These are general wellness tips, not a treatment plan or prescription. Ask a dermatologist or pharmacist before using any medicine or treatment.',
          ),
        ],
      ),
      bottomNavigationBar: DDBottomBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DDOutlineButton(
              label: 'Find a Dermatologist',
              icon: Icons.location_on_outlined,
              onPressed: () => ddSnack(
                context,
                'Dermatologist locator will be available in a future update.',
              ),
            ),
            const SizedBox(height: 10),
            DDPrimaryButton(
              label: 'Back to Dashboard',
              icon: Icons.home_rounded,
              onPressed: () => ddPopToDashboard(context),
            ),
          ],
        ),
      ),
    );
  }
}

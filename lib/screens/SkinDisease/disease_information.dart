// lib/screens/disease_information.dart

import 'package:flutter/material.dart';

import 'disease_care_guidance.dart';
import 'disease_detection_common.dart';

class DiseaseInformation extends StatelessWidget {
  final DiseaseInfo disease;

  const DiseaseInformation({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar('Condition Information'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: DDColors.gradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: DDColors.primary.withOpacity(0.3),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(disease.icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        disease.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        disease.category,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Overview'),
          DDCard(
            child: Text(
              disease.overview,
              style: const TextStyle(
                fontSize: 14,
                height: 1.55,
                color: DDColors.textDark,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Common signs & symptoms'),
          DDCard(child: BulletList(items: disease.symptoms)),
          const SizedBox(height: 20),
          const SectionTitle('Common causes & triggers'),
          DDCard(
            child: BulletList(
              items: disease.causes,
              icon: Icons.bolt_rounded,
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('When to see a healthcare professional'),
          DDCard(
            color: DDColors.danger.withOpacity(0.06),
            child: BulletList(
              items: disease.seeDoctorIf,
              icon: Icons.medical_services_rounded,
              color: DDColors.danger,
            ),
          ),
          const SizedBox(height: 20),
          const DisclaimerBanner(
            text:
                'This is general educational information, not medical advice. Only a qualified healthcare professional can diagnose a skin condition.',
          ),
        ],
      ),
      bottomNavigationBar: DDBottomBar(
        child: DDPrimaryButton(
          label: 'View Care Guidance',
          icon: Icons.spa_rounded,
          onPressed: () => Navigator.push(
            context,
            ddRoute(DiseaseCareGuidance(disease: disease), 'care'),
          ),
        ),
      ),
    );
  }
}

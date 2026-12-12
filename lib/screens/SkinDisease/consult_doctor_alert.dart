import 'package:flutter/material.dart';

import 'dermatologist_locator.dart';

const Color _alertRed = Color(0xFFD64545);
const Color _alertBackground = Color(0xFFFFF1F1);
const Color _alertBorder = Color(0xFFF3C5C5);
const Color _darkText = Color(0xFF302747);
const Color _mutedText = Color(0xFF6E6685);

/// Warning card shown on the scan result when the detected condition is
/// severe. It tells the user to see a doctor and opens the dermatologist
/// locator.
///
/// Usage on the results screen:
/// ```dart
/// if (ConsultDoctorAlert.isSevere(severityText))
///   ConsultDoctorAlert(conditionName: conditionText),
/// ```
class ConsultDoctorAlert extends StatelessWidget {
  final String? conditionName;

  const ConsultDoctorAlert({super.key, this.conditionName});

  /// True for severity labels such as "Severe", "High", "Critical" or
  /// "Serious" (case-insensitive). "Moderate" and "Mild" return false.
  static bool isSevere(String? severity) {
    final s = (severity ?? '').toLowerCase().trim();
    return s.contains('severe') ||
        s == 'high' ||
        s == 'critical' ||
        s == 'serious';
  }

  @override
  Widget build(BuildContext context) {
    final name = conditionName?.trim() ?? '';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _alertBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _alertBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: _alertRed,
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Please consult a doctor',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: _alertRed,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      name.isEmpty
                          ? 'This result looks severe. Please see a '
                              'dermatologist as soon as possible for a '
                              'proper examination and treatment.'
                          : 'This result for $name looks severe. Please see '
                              'a dermatologist as soon as possible for a '
                              'proper examination and treatment.',
                      style: const TextStyle(
                        fontSize: 13.5,
                        height: 1.5,
                        color: _darkText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'If the area is spreading fast, bleeding, very painful, or you '
            'have a fever, seek medical care right away.',
            style: TextStyle(fontSize: 12.5, height: 1.45, color: _mutedText),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () => DermatologistLocator.open(context),
              icon: const Icon(Icons.medical_services_outlined, size: 20),
              label: const Text(
                'Consult a Dermatologist',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: DermColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

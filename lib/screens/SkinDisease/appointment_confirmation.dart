import 'package:flutter/material.dart';

import '../service_selection.dart';
import 'dermatologist_locator.dart';

/// Screen 4: appointment summary + confirmation status (demo only).
class AppointmentConfirmation extends StatefulWidget {
  final Dermatologist dermatologist;
  final DateTime date;
  final String slot;
  final String patientName;
  final String phone;
  final String email;
  final String notes;

  const AppointmentConfirmation({
    super.key,
    required this.dermatologist,
    required this.date,
    required this.slot,
    required this.patientName,
    required this.phone,
    this.email = '',
    this.notes = '',
  });

  @override
  State<AppointmentConfirmation> createState() =>
      _AppointmentConfirmationState();
}

class _AppointmentConfirmationState extends State<AppointmentConfirmation> {
  late final String _reference;

  @override
  void initState() {
    super.initState();
    // Demo reference number, generated locally. Not a real booking ID.
    final n = DateTime.now().millisecondsSinceEpoch % 1000000;
    _reference = 'SN-${n.toString().padLeft(6, '0')}';
  }

  /// Goes specifically to DiseaseDetectionDashboard (never Welcome/Login).
  /// Every route above the app's first route is removed, including the
  /// locator, details and the screen that opened the module, then a fresh
  /// dashboard is shown.
  void _returnToDashboard() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => ServiceSelectionScreen(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.dermatologist;

    return Scaffold(
      backgroundColor: DermColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: DermColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Appointment Summary',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        children: [
          // Status header
          Center(
            child: Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x1F2E9E6B),
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                size: 56,
                color: DermColors.success,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Appointment Confirmed',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: DermColors.darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Your request for ${DermDemoData.formatDate(widget.date)} '
            'has been recorded.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
              color: DermColors.mutedText,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0x1F2E9E6B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.verified_rounded,
                    size: 18,
                    color: DermColors.success,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Status: Confirmed (Demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: DermColors.success,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Reference
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [DermColors.primary, DermColors.lightPurple],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.confirmation_number_outlined,
                  color: Colors.white,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Reference no.',
                    style: TextStyle(color: Colors.white, fontSize: 13.5),
                  ),
                ),
                Text(
                  _reference,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),

          DermSectionCard(
            title: 'Doctor & Clinic',
            icon: Icons.medical_services_outlined,
            child: Column(
              children: [
                DermInfoRow(
                  icon: Icons.person_outline_rounded,
                  label: 'Doctor',
                  value: d.name,
                ),
                DermInfoRow(
                  icon: Icons.healing_outlined,
                  label: 'Specialty',
                  value: d.specialization,
                ),
                DermInfoRow(
                  icon: Icons.local_hospital_outlined,
                  label: 'Clinic',
                  value: d.clinicName,
                ),
                DermInfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Address',
                  value: '${d.address}, ${d.location}',
                ),
                DermInfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Clinic phone',
                  value: d.phone,
                ),
              ],
            ),
          ),

          DermSectionCard(
            title: 'Appointment',
            icon: Icons.event_available_outlined,
            child: Column(
              children: [
                DermInfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'Date',
                  value: DermDemoData.formatDate(widget.date),
                ),
                DermInfoRow(
                  icon: Icons.access_time_rounded,
                  label: 'Time',
                  value: widget.slot,
                ),
                DermInfoRow(
                  icon: Icons.payments_outlined,
                  label: 'Fee',
                  value: 'PKR ${d.fee} (pay at clinic)',
                ),
              ],
            ),
          ),

          DermSectionCard(
            title: 'Patient',
            icon: Icons.badge_outlined,
            child: Column(
              children: [
                DermInfoRow(
                  icon: Icons.person_outline_rounded,
                  label: 'Name',
                  value: widget.patientName,
                ),
                DermInfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: widget.phone,
                ),
                if (widget.email.isNotEmpty)
                  DermInfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: widget.email,
                  ),
                if (widget.notes.isNotEmpty)
                  DermInfoRow(
                    icon: Icons.notes_rounded,
                    label: 'Reason',
                    value: widget.notes,
                  ),
              ],
            ),
          ),

          // Demo disclaimer
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: DermColors.tint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 20,
                  color: DermColors.primary,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'This is a demo. No real appointment has been made and no '
                    'data was sent anywhere. In a real clinic, please contact '
                    'them directly to book. Skin Nova AI gives guidance only '
                    'and does not replace a doctor\'s diagnosis.',
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: DermColors.darkText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: DermColors.border)),
          ),
          child: SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _returnToDashboard,
              icon: const Icon(Icons.home_rounded),
              label: const Text(
                'Return to Dashboard',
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
        ),
      ),
    );
  }
}

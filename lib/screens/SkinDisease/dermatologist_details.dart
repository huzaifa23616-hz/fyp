import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'appointment_booking.dart';
import 'dermatologist_locator.dart';

/// Screen 2: Dermatologist profile, clinic details and upcoming free slots.
class DermatologistDetails extends StatelessWidget {
  final Dermatologist dermatologist;

  const DermatologistDetails({super.key, required this.dermatologist});

  void _openBooking(
    BuildContext context, {
    DateTime? date,
    String? slot,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AppointmentBooking(
          dermatologist: dermatologist,
          initialDate: date,
          initialSlot: slot,
        ),
      ),
    );
  }

  void _copy(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: DermColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = dermatologist;
    final upcomingDates = DermDemoData.nextAvailableDates(d, count: 3);

    return Scaffold(
      backgroundColor: DermColors.background,
      appBar: AppBar(
        backgroundColor: DermColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Dermatologist Profile',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          // Profile header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [DermColors.primary, DermColors.lightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    DermAvatar(initials: d.initials, size: 72, onDark: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            d.specialization,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DermRatingPill(rating: d.rating, onDark: true),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _StatTile(
                      value: '${d.experienceYears} yrs',
                      label: 'Experience',
                    ),
                    const SizedBox(width: 10),
                    _StatTile(
                      value: '${d.patientsTreated}+',
                      label: 'Patients',
                    ),
                    const SizedBox(width: 10),
                    _StatTile(value: 'PKR ${d.fee}', label: 'Fee'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Demo notice
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: DermColors.tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: DermColors.primary,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Demo profile: this is sample data, not a real doctor.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: DermColors.darkText,
                    ),
                  ),
                ),
              ],
            ),
          ),

          DermSectionCard(
            title: 'About',
            icon: Icons.person_outline_rounded,
            child: Text(
              d.about,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: DermColors.darkText,
              ),
            ),
          ),

          DermSectionCard(
            title: 'Qualifications & Specialization',
            icon: Icons.school_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: DermColors.tint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    d.specialization,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: DermColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...d.qualifications.map(
                  (q) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 18,
                          color: DermColors.lightPurple,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            q,
                            style: const TextStyle(
                              fontSize: 14,
                              color: DermColors.darkText,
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

          DermSectionCard(
            title: 'Clinic Details',
            icon: Icons.local_hospital_outlined,
            child: Column(
              children: [
                DermInfoRow(
                  icon: Icons.business_outlined,
                  label: 'Clinic',
                  value: d.clinicName,
                ),
                DermInfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Address',
                  value: '${d.address}, ${d.location}',
                ),
                DermInfoRow(
                  icon: Icons.access_time_rounded,
                  label: 'Timings',
                  value: d.timings,
                ),
                DermInfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: d.phone,
                ),
                DermInfoRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: d.email,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _copy(context, 'Phone number', d.phone),
                        icon: const Icon(Icons.copy_rounded, size: 16),
                        label: const Text('Copy Phone'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: DermColors.primary,
                          side: const BorderSide(color: DermColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            _copy(context, 'Clinic address', d.address),
                        icon: const Icon(Icons.copy_rounded, size: 16),
                        label: const Text('Copy Address'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: DermColors.primary,
                          side: const BorderSide(color: DermColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          DermSectionCard(
            title: 'Available Appointment Slots',
            icon: Icons.event_available_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Works on: ${DermDemoData.workingDaysLabel(d)}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: DermColors.mutedText,
                  ),
                ),
                const SizedBox(height: 12),
                if (upcomingDates.isEmpty)
                  const Text(
                    'No free slots in the next 2 weeks.',
                    style: TextStyle(color: DermColors.mutedText),
                  )
                else
                  ...upcomingDates.map((date) {
                    final slots = DermDemoData.availableSlots(d, date);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            DermDemoData.formatDate(date),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: DermColors.darkText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: slots.map((s) {
                              return InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () =>
                                    _openBooking(context, date: date, slot: s),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: DermColors.background,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: DermColors.lightPurple,
                                    ),
                                  ),
                                  child: Text(
                                    s,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: DermColors.primary,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    );
                  }),
                const Text(
                  'Tap a slot to book it, or use Book Appointment below to '
                  'pick another date.',
                  style: TextStyle(fontSize: 12.5, color: DermColors.mutedText),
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
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Consultation fee',
                    style: TextStyle(
                      fontSize: 12,
                      color: DermColors.mutedText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'PKR ${d.fee}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: DermColors.darkText,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => _openBooking(context),
                    icon: const Icon(Icons.calendar_month_rounded, size: 20),
                    label: const Text(
                      'Book Appointment',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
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
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;

  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0x26FFFFFF),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

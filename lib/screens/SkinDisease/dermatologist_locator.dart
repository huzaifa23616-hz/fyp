import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'appointment_booking.dart';
import 'dermatologist_details.dart';

// ---------------------------------------------------------------------------
// Theme constants for this module (same hex values as the Skin Nova AI theme).
// If disease_detection_common.dart already exposes equivalent constants you can
// point these at them, e.g. `static const Color primary = kPrimaryPurple;`
// ---------------------------------------------------------------------------
class DermColors {
  DermColors._();

  static const Color primary = Color(0xFF5636B5);
  static const Color lightPurple = Color(0xFF7B5CE0);
  static const Color background = Color(0xFFF8F6FF);
  static const Color darkText = Color(0xFF302747);
  static const Color mutedText = Color(0xFF6E6788);
  static const Color border = Color(0xFFE4DDF7);
  static const Color tint = Color(0xFFEFEAFB);
  static const Color success = Color(0xFF2E9E6B);
  static const Color star = Color(0xFFF5A623);
  static const Color disabled = Color(0xFFEDEBF3);
}

// ---------------------------------------------------------------------------
// Model
// ---------------------------------------------------------------------------
class Dermatologist {
  final String id;
  final String name;
  final String specialization;
  final List<String> qualifications;
  final String about;
  final int experienceYears;
  final int patientsTreated;
  final double rating;
  final int fee; // consultation fee in PKR (demo)
  final String clinicName;
  final String address;
  final String area;
  final String city;
  final String phone;
  final String email;
  final String timings;
  final List<int> workingDays; // DateTime.monday (1) ... DateTime.sunday (7)
  final List<String> slots; // e.g. '09:00 AM'

  const Dermatologist({
    required this.id,
    required this.name,
    required this.specialization,
    required this.qualifications,
    required this.about,
    required this.experienceYears,
    required this.patientsTreated,
    required this.rating,
    required this.fee,
    required this.clinicName,
    required this.address,
    required this.area,
    required this.city,
    required this.phone,
    required this.email,
    required this.timings,
    required this.workingDays,
    required this.slots,
  });

  String get location => '$area, $city';

  String get initials {
    final parts = name.replaceFirst('Dr. ', '').trim().split(' ');
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.length > 1 && parts.last.isNotEmpty ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }
}

// ---------------------------------------------------------------------------
// DEMO DATA ONLY - every name, clinic, phone number and email below is
// fictional and exists purely for the Skin Nova AI prototype.
// ---------------------------------------------------------------------------
class DermDemoData {
  DermDemoData._();

  static const List<String> specializations = [
    'All',
    'General Dermatology',
    'Cosmetic Dermatology',
    'Pediatric Dermatology',
    'Skin Allergy & Eczema',
    'Hair & Scalp',
    'Dermatologic Surgery',
  ];

  static const List<String> cities = [
    'All Cities',
    'Karachi',
    'Lahore',
    'Islamabad',
    'Rawalpindi',
    'Peshawar',
  ];

  static const List<String> _slotsA = [
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '12:00 PM',
    '04:00 PM',
    '04:30 PM',
    '05:00 PM',
    '05:30 PM',
  ];

  static const List<String> _slotsB = [
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '11:30 AM',
    '02:00 PM',
    '02:30 PM',
    '03:00 PM',
    '06:00 PM',
    '06:30 PM',
    '07:00 PM',
  ];

  static const List<Dermatologist> doctors = [
    Dermatologist(
      id: 'd1',
      name: 'Dr. Ayesha Rahman',
      specialization: 'General Dermatology',
      qualifications: [
        'MBBS - Demo Medical College',
        'FCPS (Dermatology)',
        'Diploma in Clinical Dermatology',
      ],
      about:
          'Sample profile: focuses on common skin conditions such as acne, '
          'fungal infections, rashes and long-term skin care planning.',
      experienceYears: 12,
      patientsTreated: 4800,
      rating: 4.8,
      fee: 2500,
      clinicName: 'Demo Skin Care Clinic',
      address: 'Suite 4, Sample Plaza, Main Boulevard',
      area: 'Clifton',
      city: 'Karachi',
      phone: '+92 300 000 0001',
      email: 'demo.clinic1@example.com',
      timings: 'Mon - Sat, 09:00 AM - 06:00 PM',
      workingDays: [1, 2, 3, 4, 5, 6],
      slots: _slotsA,
    ),
    Dermatologist(
      id: 'd2',
      name: 'Dr. Imran Siddiqui',
      specialization: 'Cosmetic Dermatology',
      qualifications: [
        'MBBS - Demo Medical University',
        'MCPS (Dermatology)',
        'Certificate in Aesthetic Medicine',
      ],
      about:
          'Sample profile: helps with pigmentation, scars, anti-aging '
          'treatments and healthy-skin routines.',
      experienceYears: 9,
      patientsTreated: 3100,
      rating: 4.6,
      fee: 3000,
      clinicName: 'Sample Glow Dermatology Centre',
      address: 'Floor 2, Example Tower, Shahrah Road',
      area: 'Gulshan-e-Iqbal',
      city: 'Karachi',
      phone: '+92 300 000 0002',
      email: 'demo.clinic2@example.com',
      timings: 'Mon - Fri, 10:00 AM - 08:00 PM',
      workingDays: [1, 2, 3, 4, 5],
      slots: _slotsB,
    ),
    Dermatologist(
      id: 'd3',
      name: 'Dr. Sana Malik',
      specialization: 'Pediatric Dermatology',
      qualifications: [
        'MBBS - Demo Medical College',
        'FCPS (Dermatology)',
        'Fellowship in Pediatric Skin Disorders',
      ],
      about:
          'Sample profile: cares for babies, children and teenagers with '
          'eczema, birthmarks, rashes and allergies.',
      experienceYears: 14,
      patientsTreated: 5600,
      rating: 4.9,
      fee: 3500,
      clinicName: 'Demo Little Skin Clinic',
      address: 'House 12, Sample Street, Block B',
      area: 'Gulberg',
      city: 'Lahore',
      phone: '+92 300 000 0003',
      email: 'demo.clinic3@example.com',
      timings: 'Mon - Sat, 09:00 AM - 05:30 PM',
      workingDays: [1, 2, 3, 4, 5, 6],
      slots: _slotsA,
    ),
    Dermatologist(
      id: 'd4',
      name: 'Dr. Bilal Hussain',
      specialization: 'Skin Allergy & Eczema',
      qualifications: [
        'MBBS - Demo Medical University',
        'MRCP (Dermatology) - Demo',
        'Diploma in Allergy Management',
      ],
      about:
          'Sample profile: works on allergic skin reactions, eczema, '
          'psoriasis and sensitive-skin problems.',
      experienceYears: 11,
      patientsTreated: 3900,
      rating: 4.5,
      fee: 2800,
      clinicName: 'Example Allergy & Skin Hospital',
      address: 'OPD Block, Demo Road',
      area: 'DHA Phase 5',
      city: 'Lahore',
      phone: '+92 300 000 0004',
      email: 'demo.clinic4@example.com',
      timings: 'Tue - Sun, 11:00 AM - 07:00 PM',
      workingDays: [2, 3, 4, 5, 6, 7],
      slots: _slotsB,
    ),
    Dermatologist(
      id: 'd5',
      name: 'Dr. Nadia Farooq',
      specialization: 'Hair & Scalp',
      qualifications: [
        'MBBS - Demo Medical College',
        'FCPS (Dermatology)',
        'Certificate in Trichology',
      ],
      about:
          'Sample profile: treats hair fall, dandruff, scalp infections and '
          'nail problems with step-by-step care plans.',
      experienceYears: 8,
      patientsTreated: 2700,
      rating: 4.7,
      fee: 3000,
      clinicName: 'Demo Hair & Skin Studio',
      address: 'Shop 7, Sample Centre, F-7 Markaz',
      area: 'F-7',
      city: 'Islamabad',
      phone: '+92 300 000 0005',
      email: 'demo.clinic5@example.com',
      timings: 'Mon - Fri, 10:00 AM - 07:00 PM',
      workingDays: [1, 2, 3, 4, 5],
      slots: _slotsB,
    ),
    Dermatologist(
      id: 'd6',
      name: 'Dr. Hamza Tariq',
      specialization: 'Dermatologic Surgery',
      qualifications: [
        'MBBS - Demo Medical University',
        'FCPS (Dermatology)',
        'Fellowship in Skin Surgery',
      ],
      about:
          'Sample profile: handles mole checks, skin growths, biopsies and '
          'minor skin procedures.',
      experienceYears: 15,
      patientsTreated: 6200,
      rating: 4.8,
      fee: 4000,
      clinicName: 'Sample Skin Surgery Centre',
      address: 'Level 1, Example Medical Complex',
      area: 'G-9',
      city: 'Islamabad',
      phone: '+92 300 000 0006',
      email: 'demo.clinic6@example.com',
      timings: 'Mon - Thu, 09:00 AM - 04:00 PM',
      workingDays: [1, 2, 3, 4],
      slots: _slotsA,
    ),
    Dermatologist(
      id: 'd7',
      name: 'Dr. Zainab Qureshi',
      specialization: 'General Dermatology',
      qualifications: [
        'MBBS - Demo Medical College',
        'MCPS (Dermatology)',
      ],
      about:
          'Sample profile: provides everyday skin care for acne, rashes, '
          'fungal infections and skin check-ups.',
      experienceYears: 7,
      patientsTreated: 2300,
      rating: 4.4,
      fee: 2000,
      clinicName: 'Demo Family Skin Clinic',
      address: 'Plot 21, Sample Road, Satellite Town',
      area: 'Satellite Town',
      city: 'Rawalpindi',
      phone: '+92 300 000 0007',
      email: 'demo.clinic7@example.com',
      timings: 'Mon - Sat, 10:00 AM - 08:00 PM',
      workingDays: [1, 2, 3, 4, 5, 6],
      slots: _slotsB,
    ),
    Dermatologist(
      id: 'd8',
      name: 'Dr. Usman Khalid',
      specialization: 'Cosmetic Dermatology',
      qualifications: [
        'MBBS - Demo Medical University',
        'FCPS (Dermatology)',
        'Diploma in Laser Therapy',
      ],
      about:
          'Sample profile: offers advice on acne scars, dark spots and '
          'safe skin-brightening care.',
      experienceYears: 10,
      patientsTreated: 3400,
      rating: 4.5,
      fee: 2700,
      clinicName: 'Example Aesthetic & Skin Clinic',
      address: 'Main University Road, Sample Plaza',
      area: 'University Town',
      city: 'Peshawar',
      phone: '+92 300 000 0008',
      email: 'demo.clinic8@example.com',
      timings: 'Mon - Sat, 09:30 AM - 06:30 PM',
      workingDays: [1, 2, 3, 4, 5, 6],
      slots: _slotsA,
    ),
  ];

  // ----- Helpers (demo availability logic, no backend) ---------------------

  static const List<String> _weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String weekdayShort(DateTime d) => _weekdays[d.weekday - 1];
  static String monthShort(DateTime d) => _months[d.month - 1];

  /// Example: "Mon, 7 Dec 2026"
  static String formatDate(DateTime d) =>
      '${weekdayShort(d)}, ${d.day} ${monthShort(d)} ${d.year}';

  static DateTime today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  static String workingDaysLabel(Dermatologist d) =>
      d.workingDays.map((w) => _weekdays[w - 1]).join(', ');

  /// Converts '09:30 AM' / '04:00 PM' to minutes since midnight.
  static int slotMinutes(String slot) {
    final parts = slot.split(' ');
    final hm = parts[0].split(':');
    var hour = int.parse(hm[0]);
    final minute = int.parse(hm[1]);
    final isPm = parts[1].toUpperCase() == 'PM';
    if (hour == 12) hour = 0;
    if (isPm) hour += 12;
    return hour * 60 + minute;
  }

  /// Pretend availability: some slots are always "already booked" so the UI
  /// can show both states. Past slots of today are also unavailable.
  static bool isSlotAvailable(Dermatologist d, DateTime date, String slot) {
    if (!d.workingDays.contains(date.weekday)) return false;
    final now = DateTime.now();
    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;
    if (isToday && slotMinutes(slot) <= now.hour * 60 + now.minute) {
      return false;
    }
    final idSum = d.id.codeUnits.fold<int>(0, (a, b) => a + b);
    final seed = idSum + date.day * 3 + date.month + d.slots.indexOf(slot) * 7;
    return seed % 4 != 0;
  }

  static List<String> availableSlots(Dermatologist d, DateTime date) {
    return d.slots.where((s) => isSlotAvailable(d, date, s)).toList();
  }

  /// The next [count] dates (within [searchDays]) that still have free slots.
  static List<DateTime> nextAvailableDates(
    Dermatologist d, {
    int count = 3,
    int searchDays = 14,
  }) {
    final start = today();
    final result = <DateTime>[];
    for (var i = 0; i < searchDays && result.length < count; i++) {
      final date = DateTime(start.year, start.month, start.day + i);
      if (availableSlots(d, date).isNotEmpty) result.add(date);
    }
    return result;
  }

  static bool availableToday(Dermatologist d) =>
      availableSlots(d, today()).isNotEmpty;
}

// ---------------------------------------------------------------------------
// Small shared widgets used by all four screens of this module.
// ---------------------------------------------------------------------------
class DermSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const DermSectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DermColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: DermColors.tint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: DermColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: DermColors.darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class DermInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const DermInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: DermColors.lightPurple),
          const SizedBox(width: 10),
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: DermColors.mutedText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: DermColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DermAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final bool onDark;

  const DermAvatar({
    super.key,
    required this.initials,
    this.size = 56,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: onDark ? Colors.white : DermColors.tint,
        border: Border.all(
          color: onDark ? Colors.white : DermColors.border,
          width: 2,
        ),
      ),
      child: Text(
        initials,
        style: TextStyle(
          fontSize: size * 0.34,
          fontWeight: FontWeight.w800,
          color: DermColors.primary,
        ),
      ),
    );
  }
}

class DermRatingPill extends StatelessWidget {
  final double rating;
  final bool onDark;

  const DermRatingPill({super.key, required this.rating, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: onDark ? Colors.white : const Color(0xFFFFF4DD),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 15, color: DermColors.star),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: DermColors.darkText,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 1: Dermatologist Locator
// ---------------------------------------------------------------------------
class DermatologistLocator extends StatefulWidget {
  const DermatologistLocator({super.key});

  /// Single entry point used by every button that opens the locator.
  static void open(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const DermatologistLocator()),
    );
  }

  @override
  State<DermatologistLocator> createState() => _DermatologistLocatorState();
}

/// Ready-made purple button that opens [DermatologistLocator].
/// Use it on any screen: `const FindDermatologistButton(label: '...')`.
class FindDermatologistButton extends StatelessWidget {
  final String label;

  const FindDermatologistButton({
    super.key,
    this.label = 'Find a Dermatologist',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () => DermatologistLocator.open(context),
        icon: const Icon(Icons.medical_services_outlined, size: 20),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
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
    );
  }
}

class _DermatologistLocatorState extends State<DermatologistLocator> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  String _specialization = 'All';
  String _city = 'All Cities';
  double _minRating = 0;
  bool _availableToday = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _activeFilterCount {
    var count = 0;
    if (_city != 'All Cities') count++;
    if (_minRating > 0) count++;
    if (_availableToday) count++;
    return count;
  }

  List<Dermatologist> get _filtered {
    final q = _query.trim().toLowerCase();
    return DermDemoData.doctors.where((d) {
      if (_specialization != 'All' && d.specialization != _specialization) {
        return false;
      }
      if (_city != 'All Cities' && d.city != _city) return false;
      if (d.rating < _minRating) return false;
      if (_availableToday && !DermDemoData.availableToday(d)) return false;
      if (q.isEmpty) return true;
      final haystack = [
        d.name,
        d.specialization,
        d.clinicName,
        d.area,
        d.city,
        d.address,
      ].join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _specialization = 'All';
      _city = 'All Cities';
      _minRating = 0;
      _availableToday = false;
      _query = '';
      _searchController.clear();
    });
  }

  Future<void> _openFilterSheet() async {
    var tempCity = _city;
    var tempRating = _minRating;
    var tempToday = _availableToday;

    final applied = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 44,
                          height: 4,
                          decoration: BoxDecoration(
                            color: DermColors.border,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Filter Dermatologists',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: DermColors.darkText,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setSheetState(() {
                                tempCity = 'All Cities';
                                tempRating = 0;
                                tempToday = false;
                              });
                            },
                            child: const Text(
                              'Reset',
                              style: TextStyle(color: DermColors.primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'City',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: DermColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: DermDemoData.cities.map((c) {
                          final selected = tempCity == c;
                          return ChoiceChip(
                            label: Text(c),
                            selected: selected,
                            showCheckmark: false,
                            selectedColor: DermColors.primary,
                            backgroundColor: DermColors.background,
                            side: const BorderSide(color: DermColors.border),
                            labelStyle: TextStyle(
                              color:
                                  selected ? Colors.white : DermColors.darkText,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) {
                              setSheetState(() => tempCity = c);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Minimum rating',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: DermColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [0.0, 4.0, 4.5, 4.8].map((r) {
                          final selected = tempRating == r;
                          return ChoiceChip(
                            label: Text(r == 0 ? 'Any' : '${r.toString()}+'),
                            selected: selected,
                            showCheckmark: false,
                            selectedColor: DermColors.primary,
                            backgroundColor: DermColors.background,
                            side: const BorderSide(color: DermColors.border),
                            labelStyle: TextStyle(
                              color:
                                  selected ? Colors.white : DermColors.darkText,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) {
                              setSheetState(() => tempRating = r);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 10),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        activeColor: DermColors.primary,
                        title: const Text(
                          'Available today',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: DermColors.darkText,
                          ),
                        ),
                        subtitle: const Text(
                          'Only show doctors with free slots today',
                          style: TextStyle(color: DermColors.mutedText),
                        ),
                        value: tempToday,
                        onChanged: (v) {
                          setSheetState(() => tempToday = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: DermColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () => Navigator.of(sheetContext).pop(true),
                          child: const Text(
                            'Apply Filters',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    if (applied == true && mounted) {
      setState(() {
        _city = tempCity;
        _minRating = tempRating;
        _availableToday = tempToday;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;

    return Scaffold(
      backgroundColor: DermColors.background,
      appBar: AppBar(
        backgroundColor: DermColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Find a Dermatologist',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          // Purple header with search + filter button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            decoration: const BoxDecoration(
              color: DermColors.primary,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    textInputAction: TextInputAction.search,
                    style: const TextStyle(color: DermColors.darkText),
                    decoration: InputDecoration(
                      hintText: 'Search by city, area or doctor',
                      hintStyle: const TextStyle(color: DermColors.mutedText),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: DermColors.primary,
                      ),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(
                                Icons.close_rounded,
                                color: DermColors.mutedText,
                              ),
                              onPressed: () {
                                setState(() {
                                  _query = '';
                                  _searchController.clear();
                                });
                              },
                            ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: _openFilterSheet,
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          color: DermColors.primary,
                        ),
                      ),
                      if (_activeFilterCount > 0)
                        Positioned(
                          top: -4,
                          right: -4,
                          child: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DermColors.lightPurple,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: DermColors.primary,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              '$_activeFilterCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Specialization quick filters
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: DermDemoData.specializations.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final label = DermDemoData.specializations[index];
                final selected = _specialization == label;
                return ChoiceChip(
                  label: Text(label),
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: DermColors.primary,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: DermColors.border),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : DermColors.darkText,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  onSelected: (_) => setState(() => _specialization = label),
                );
              },
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                // Demo data notice
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 14),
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
                          'Demo data: the doctors, clinics and contact details '
                          'shown here are fictional samples for this prototype.',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.35,
                            color: DermColors.darkText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    '${results.length} dermatologist'
                    '${results.length == 1 ? '' : 's'} found',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: DermColors.darkText,
                    ),
                  ),
                ),
                if (results.isEmpty)
                  _EmptyState(onReset: _resetFilters)
                else
                  ...results.map((d) => _DermatologistCard(doctor: d)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onReset;

  const _EmptyState({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DermColors.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.search_off_rounded,
            size: 48,
            color: DermColors.lightPurple,
          ),
          const SizedBox(height: 12),
          const Text(
            'No dermatologists found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: DermColors.darkText,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different city or area, or clear your filters.',
            textAlign: TextAlign.center,
            style: TextStyle(color: DermColors.mutedText),
          ),
          const SizedBox(height: 14),
          OutlinedButton(
            onPressed: onReset,
            style: OutlinedButton.styleFrom(
              foregroundColor: DermColors.primary,
              side: const BorderSide(color: DermColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Clear all filters'),
          ),
        ],
      ),
    );
  }
}

class _DermatologistCard extends StatelessWidget {
  final Dermatologist doctor;

  const _DermatologistCard({required this.doctor});

  void _copyPhone(BuildContext context) {
    Clipboard.setData(ClipboardData(text: doctor.phone));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Phone number copied: ${doctor.phone}'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: DermColors.primary,
      ),
    );
  }

  void _openProfile(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DermatologistDetails(dermatologist: doctor),
      ),
    );
  }

  void _openBooking(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AppointmentBooking(dermatologist: doctor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final availableToday = DermDemoData.availableToday(doctor);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DermColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x145636B5),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DermAvatar(initials: doctor.initials),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: DermColors.darkText,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doctor.specialization,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: DermColors.lightPurple,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        DermRatingPill(rating: doctor.rating),
                        const SizedBox(width: 8),
                        Text(
                          '${doctor.experienceYears} yrs exp.',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: DermColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: DermColors.border),
          const SizedBox(height: 8),
          DermInfoRow(
            icon: Icons.local_hospital_outlined,
            label: 'Clinic',
            value: doctor.clinicName,
          ),
          DermInfoRow(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: doctor.location,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Icon(
                  Icons.phone_outlined,
                  size: 18,
                  color: DermColors.lightPurple,
                ),
                const SizedBox(width: 10),
                const SizedBox(
                  width: 82,
                  child: Text(
                    'Contact',
                    style: TextStyle(fontSize: 13, color: DermColors.mutedText),
                  ),
                ),
                Expanded(
                  child: Text(
                    doctor.phone,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: DermColors.darkText,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => _copyPhone(context),
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 18,
                      color: DermColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                availableToday
                    ? Icons.check_circle_rounded
                    : Icons.schedule_rounded,
                size: 16,
                color: availableToday
                    ? DermColors.success
                    : DermColors.mutedText,
              ),
              const SizedBox(width: 6),
              Text(
                availableToday ? 'Slots available today' : 'Not available today',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: availableToday
                      ? DermColors.success
                      : DermColors.mutedText,
                ),
              ),
              const Spacer(),
              Text(
                'PKR ${doctor.fee}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: DermColors.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _openProfile(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: DermColors.primary,
                    side: const BorderSide(color: DermColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'View Profile',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _openBooking(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DermColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Book Appointment',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

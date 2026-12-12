import 'package:flutter/material.dart';

import 'appointment_confirmation.dart';
import 'dermatologist_locator.dart';

/// Screen 3: choose a date + time slot, enter patient details, confirm.
/// Frontend-only: nothing is sent anywhere.
class AppointmentBooking extends StatefulWidget {
  final Dermatologist dermatologist;
  final DateTime? initialDate;
  final String? initialSlot;

  const AppointmentBooking({
    super.key,
    required this.dermatologist,
    this.initialDate,
    this.initialSlot,
  });

  @override
  State<AppointmentBooking> createState() => _AppointmentBookingState();
}

class _AppointmentBookingState extends State<AppointmentBooking> {
  static const int _daysToShow = 14;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  late final List<DateTime> _dates;
  DateTime? _selectedDate;
  String? _selectedSlot;

  Dermatologist get _doctor => widget.dermatologist;

  @override
  void initState() {
    super.initState();
    final start = DermDemoData.today();
    _dates = List<DateTime>.generate(
      _daysToShow,
      (i) => DateTime(start.year, start.month, start.day + i),
    );

    // Pre-select date/slot if the user tapped a slot on the profile screen.
    final initialDate = widget.initialDate;
    if (initialDate != null && _hasSlots(initialDate)) {
      _selectedDate = initialDate;
      final slot = widget.initialSlot;
      if (slot != null &&
          DermDemoData.isSlotAvailable(_doctor, initialDate, slot)) {
        _selectedSlot = slot;
      }
    } else {
      final next = DermDemoData.nextAvailableDates(
        _doctor,
        count: 1,
        searchDays: _daysToShow,
      );
      if (next.isNotEmpty) _selectedDate = next.first;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _hasSlots(DateTime date) =>
      DermDemoData.availableSlots(_doctor, date).isNotEmpty;

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  void _confirm() {
    final date = _selectedDate;
    final slot = _selectedSlot;

    if (date == null || slot == null) {
      _showMessage('Please select a date and a time slot.');
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) {
      _showMessage('Please fix the highlighted fields.');
      return;
    }

    // Replace this screen so "back" from the confirmation goes to the profile
    // rather than back into a half-finished form.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => AppointmentConfirmation(
          dermatologist: _doctor,
          date: date,
          slot: slot,
          patientName: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
          email: _emailController.text.trim(),
          notes: _notesController.text.trim(),
        ),
      ),
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
        backgroundColor: DermColors.primary,
      ),
    );
  }

  InputDecoration _fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: DermColors.mutedText),
      prefixIcon: Icon(icon, color: DermColors.lightPurple),
      filled: true,
      fillColor: DermColors.background,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: DermColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: DermColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: DermColors.primary, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.6),
      ),
    );
  }

  Widget _slotGroup(String title, List<String> slots, DateTime date) {
    if (slots.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: DermColors.mutedText,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: slots.map((slot) {
              final available =
                  DermDemoData.isSlotAvailable(_doctor, date, slot);
              final selected = _selectedSlot == slot;
              return ChoiceChip(
                label: Text(slot),
                selected: selected,
                showCheckmark: false,
                selectedColor: DermColors.primary,
                backgroundColor: Colors.white,
                disabledColor: DermColors.disabled,
                side: BorderSide(
                  color: available ? DermColors.border : Colors.transparent,
                ),
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? Colors.white
                      : available
                          ? DermColors.darkText
                          : const Color(0xFFABA6BD),
                  decoration:
                      available ? TextDecoration.none : TextDecoration.lineThrough,
                ),
                onSelected: available
                    ? (_) => setState(() => _selectedSlot = slot)
                    : null,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = _doctor;
    final date = _selectedDate;

    final morning = <String>[];
    final afternoon = <String>[];
    final evening = <String>[];
    for (final s in d.slots) {
      final minutes = DermDemoData.slotMinutes(s);
      if (minutes < 12 * 60) {
        morning.add(s);
      } else if (minutes < 17 * 60) {
        afternoon.add(s);
      } else {
        evening.add(s);
      }
    }

    return Scaffold(
      backgroundColor: DermColors.background,
      appBar: AppBar(
        backgroundColor: DermColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Book Appointment',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            // Doctor summary
            Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: DermColors.border),
              ),
              child: Row(
                children: [
                  DermAvatar(initials: d.initials, size: 52),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: DermColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          d.specialization,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: DermColors.lightPurple,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${d.clinicName} - ${d.location}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: DermColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Step 1: date
            DermSectionCard(
              title: '1. Select Date',
              icon: Icons.calendar_today_outlined,
              child: SizedBox(
                height: 84,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _dates.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final day = _dates[index];
                    final enabled = _hasSlots(day);
                    final selected = date != null && _sameDay(day, date);
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: enabled
                          ? () => setState(() {
                                _selectedDate = day;
                                if (_selectedSlot != null &&
                                    !DermDemoData.isSlotAvailable(
                                      d,
                                      day,
                                      _selectedSlot!,
                                    )) {
                                  _selectedSlot = null;
                                }
                              })
                          : null,
                      child: Container(
                        width: 62,
                        decoration: BoxDecoration(
                          color: selected
                              ? DermColors.primary
                              : enabled
                                  ? DermColors.background
                                  : DermColors.disabled,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected
                                ? DermColors.primary
                                : DermColors.border,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DermDemoData.weekdayShort(day),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: selected
                                    ? Colors.white
                                    : enabled
                                        ? DermColors.mutedText
                                        : const Color(0xFFABA6BD),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${day.day}',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: selected
                                    ? Colors.white
                                    : enabled
                                        ? DermColors.darkText
                                        : const Color(0xFFABA6BD),
                              ),
                            ),
                            Text(
                              DermDemoData.monthShort(day),
                              style: TextStyle(
                                fontSize: 11.5,
                                color: selected
                                    ? Colors.white
                                    : enabled
                                        ? DermColors.mutedText
                                        : const Color(0xFFABA6BD),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Step 2: time slot
            DermSectionCard(
              title: '2. Select Time Slot',
              icon: Icons.access_time_rounded,
              child: date == null
                  ? const Text(
                      'No free dates in the next 2 weeks for this doctor.',
                      style: TextStyle(color: DermColors.mutedText),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DermDemoData.formatDate(date),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: DermColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _slotGroup('Morning', morning, date),
                        _slotGroup('Afternoon', afternoon, date),
                        _slotGroup('Evening', evening, date),
                        const Text(
                          'Crossed-out slots are already taken (demo).',
                          style: TextStyle(
                            fontSize: 12,
                            color: DermColors.mutedText,
                          ),
                        ),
                      ],
                    ),
            ),

            // Step 3: patient details
            DermSectionCard(
              title: '3. Patient Details',
              icon: Icons.badge_outlined,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: _fieldDecoration(
                        'Patient name',
                        Icons.person_outline_rounded,
                      ),
                      validator: (value) {
                        final v = value?.trim() ?? '';
                        if (v.isEmpty) return 'Please enter the patient name';
                        if (v.length < 3) return 'Name is too short';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      decoration: _fieldDecoration(
                        'Phone number',
                        Icons.phone_outlined,
                      ),
                      validator: (value) {
                        final v = value?.trim() ?? '';
                        if (v.isEmpty) return 'Please enter a phone number';
                        final ok = RegExp(r'^\+?[0-9 \-]{10,16}$').hasMatch(v);
                        if (!ok) return 'Enter a valid phone number';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: _fieldDecoration(
                        'Email (optional)',
                        Icons.email_outlined,
                      ),
                      validator: (value) {
                        final v = value?.trim() ?? '';
                        if (v.isEmpty) return null;
                        final ok =
                            RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
                        if (!ok) return 'Enter a valid email address';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _notesController,
                      maxLines: 3,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: _fieldDecoration(
                        'Reason for visit (optional)',
                        Icons.notes_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: DermColors.border)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.event_note_outlined,
                    size: 18,
                    color: DermColors.lightPurple,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      date != null && _selectedSlot != null
                          ? '${DermDemoData.formatDate(date)} at $_selectedSlot'
                          : 'Select a date and time slot',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: _selectedSlot != null
                            ? DermColors.darkText
                            : DermColors.mutedText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _confirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DermColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Confirm Appointment',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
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

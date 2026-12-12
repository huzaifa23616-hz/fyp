import 'package:flutter/material.dart';

import 'skin_care_common.dart';

class _Log {
  final String date;
  final int rating; // 1–5
  final List<String> tags;
  final String note;
  const _Log(this.date, this.rating, this.tags, this.note);
}

const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String _fmt(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

const List<IconData> _ratingIcons = [
  Icons.sentiment_very_dissatisfied,
  Icons.sentiment_dissatisfied,
  Icons.sentiment_neutral,
  Icons.sentiment_satisfied,
  Icons.sentiment_very_satisfied,
];

const List<String> _ratingLabels = [
  'Poor',
  'Not great',
  'Okay',
  'Good',
  'Great',
];

const List<Color> _ratingColors = [
  Color(0xFFD9534F),
  Color(0xFFE67E4A),
  Color(0xFFE09A1A),
  Color(0xFF7FB069),
  Color(0xFF2E9B6A),
];

class SkinProgressTrackerScreen extends StatefulWidget {
  const SkinProgressTrackerScreen({super.key});

  @override
  State<SkinProgressTrackerScreen> createState() =>
      _SkinProgressTrackerScreenState();
}

class _SkinProgressTrackerScreenState extends State<SkinProgressTrackerScreen> {
  // Sample data only – replace with backend data later.
  static const List<String> _metrics = ['Hydration', 'Clarity', 'Oil Balance'];

  static const List<String> _weekLabels = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];
  static const List<String> _monthLabels = ['Week 1', 'Week 2', 'Week 3', 'Week 4'];

  static const List<List<int>> _weekData = [
    [58, 62, 60, 68, 70, 72, 75], // Hydration
    [55, 57, 60, 59, 64, 66, 70], // Clarity
    [48, 52, 55, 57, 56, 60, 63], // Oil balance
  ];
  static const List<List<int>> _monthData = [
    [55, 62, 68, 74],
    [50, 58, 63, 69],
    [45, 52, 58, 63],
  ];

  int _period = 0; // 0 = week, 1 = month
  int _metric = 0;

  final List<bool> _adherence = [true, true, false, true, true, true, false];
  late final List<_Log> _logs;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _logs = [
      _Log(_fmt(now.subtract(const Duration(days: 1))), 4, ['Calm', 'Glowing'],
          'Skin felt hydrated after the new moisturizer.'),
      _Log(_fmt(now.subtract(const Duration(days: 3))), 3, ['Oily'],
          'Slight shine by afternoon.'),
    ];
  }

  Future<void> _addCheckIn() async {
    final log = await showModalBottomSheet<_Log>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _CheckInSheet(),
    );
    if (log != null) {
      setState(() => _logs.insert(0, log));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Check-in saved.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = _period == 0 ? _weekLabels : _monthLabels;
    final values = (_period == 0 ? _weekData : _monthData)[_metric];
    final change = values.last - values.first;
    final doneDays = _adherence.where((d) => d).length;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Progress Tracker'),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
              children: [
                // Summary
                FadeSlideIn(
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kPurple, kLightPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x4D5636B5),
                          blurRadius: 26,
                          offset: Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_metrics[_metric].toUpperCase()} SCORE',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  letterSpacing: 1.3,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${values.last}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 42,
                                      fontWeight: FontWeight.w800,
                                      height: 1,
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(left: 4, bottom: 5),
                                    child: Text(
                                      '/100',
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${change >= 0 ? '+' : ''}$change pts this ${_period == 0 ? 'week' : 'month'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            change >= 0 ? Icons.trending_up : Icons.trending_down,
                            color: Colors.white,
                            size: 34,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Chart card
                FadeSlideIn(
                  order: 1,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Skin trends',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: kDark,
                                ),
                              ),
                            ),
                            _periodToggle(),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (int i = 0; i < _metrics.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: _metricChip(i),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        _chart(labels, values),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: kBackground,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.insights, size: 18, color: kPurple),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  change >= 0
                                      ? 'Your ${_metrics[_metric].toLowerCase()} is trending upward. Keep your routine consistent.'
                                      : 'Your ${_metrics[_metric].toLowerCase()} dipped slightly. Review recent products or habits.',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    height: 1.45,
                                    color: kDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Sample data for demonstration.',
                          style: TextStyle(fontSize: 11, color: kMuted),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Adherence
                FadeSlideIn(
                  order: 2,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Routine consistency',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: kDark,
                                ),
                              ),
                            ),
                            Text(
                              '$doneDays/7 days',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: kPurple,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Tap a day to mark it complete or missed.',
                          style: TextStyle(fontSize: 12, color: kMuted),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            for (int i = 0; i < 7; i++) _dayDot(i),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Milestones
                FadeSlideIn(order: 3, child: _milestones()),
                const SizedBox(height: 26),

                // Check-ins
                SectionTitle(
                  'Check-in history',
                  actionLabel: '+ New',
                  onAction: _addCheckIn,
                ),
                const SizedBox(height: 14),
                GradientButton(
                  label: "Log Today's Check-in",
                  icon: Icons.edit_note,
                  onPressed: _addCheckIn,
                ),
                const SizedBox(height: 16),
                if (_logs.isEmpty)
                  const AppCard(
                    child: Center(
                      child: Text(
                        'No check-ins yet.',
                        style: TextStyle(color: kMuted),
                      ),
                    ),
                  )
                else
                  for (final l in _logs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _logCard(l),
                    ),

                const SizedBox(height: 10),
                SecondaryButton(
                  label: 'Back to Dashboard',
                  icon: Icons.home_outlined,
                  onPressed: () => goToDashboard(context),
                ),
                const SizedBox(height: 22),
                const DisclaimerCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Pieces ──────────────────────────────────────────────
  Widget _periodToggle() {
    Widget seg(String label, int value) {
      final selected = _period == value;
      return GestureDetector(
        onTap: () => setState(() => _period = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? kPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : kPurple,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: kTint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [seg('Week', 0), seg('Month', 1)]),
    );
  }

  Widget _metricChip(int i) {
    final selected = _metric == i;
    return GestureDetector(
      onTap: () => setState(() => _metric = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? kTint : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? kPurple : kBorder),
        ),
        child: Text(
          _metrics[i],
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: selected ? kPurple : kMuted,
          ),
        ),
      ),
    );
  }

  Widget _chart(List<String> labels, List<int> values) {
    return SizedBox(
      height: 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (i) {
          final isLast = i == values.length - 1;
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${values[i]}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isLast ? kPurple : kMuted,
                  ),
                ),
                const SizedBox(height: 6),
                TweenAnimationBuilder<double>(
                  key: ValueKey('$_period-$_metric-$i'),
                  tween: Tween(begin: 0, end: values[i] * 1.1),
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.easeOutCubic,
                  builder: (context, h, _) => Container(
                    height: h,
                    margin: EdgeInsets.symmetric(
                      horizontal: values.length > 4 ? 6 : 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: isLast
                            ? const [kLightPurple, kPurple]
                            : const [Color(0xFFD9CCFF), Color(0xFFC4B2FA)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  labels[i],
                  style: const TextStyle(fontSize: 11, color: kMuted),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _dayDot(int i) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final done = _adherence[i];
    return GestureDetector(
      onTap: () => setState(() => _adherence[i] = !_adherence[i]),
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: done
                  ? const LinearGradient(colors: [kPurple, kLightPurple])
                  : null,
              color: done ? null : kBackground,
              border: Border.all(color: done ? kPurple : kBorder, width: 1.5),
            ),
            child: Icon(
              done ? Icons.check : Icons.close,
              size: 18,
              color: done ? Colors.white : const Color(0xFFB6AACF),
            ),
          ),
          const SizedBox(height: 6),
          Text(days[i], style: const TextStyle(fontSize: 11.5, color: kMuted)),
        ],
      ),
    );
  }

  Widget _milestones() {
    final items = <List<Object>>[
      [Icons.quiz_outlined, 'First assessment', SkinCareData.assessmentDone],
      [Icons.edit_note, 'First check-in', _logs.isNotEmpty],
      [Icons.local_fire_department_outlined, '5-day streak', true],
      [Icons.emoji_events_outlined, '30-day streak', false],
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Milestones',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: kDark,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final m in items)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                  decoration: BoxDecoration(
                    color: (m[2] as bool) ? kTint : kBackground,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: (m[2] as bool) ? kPurple : kBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        (m[2] as bool) ? (m[0] as IconData) : Icons.lock_outline,
                        size: 17,
                        color: (m[2] as bool) ? kPurple : kMuted,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        m[1] as String,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: (m[2] as bool) ? kPurple : kMuted,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _logCard(_Log l) {
    final color = _ratingColors[l.rating - 1];
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: color.withAlpha(30),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(_ratingIcons[l.rating - 1], color: color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _ratingLabels[l.rating - 1],
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: kDark,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l.date,
                      style: const TextStyle(fontSize: 11.5, color: kMuted),
                    ),
                  ],
                ),
                if (l.tags.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: l.tags.map((t) => PillChip(t)).toList(),
                  ),
                ],
                if (l.note.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    l.note,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: kMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Check-in bottom sheet ─────────────────────────────────
class _CheckInSheet extends StatefulWidget {
  const _CheckInSheet();

  @override
  State<_CheckInSheet> createState() => _CheckInSheetState();
}

class _CheckInSheetState extends State<_CheckInSheet> {
  static const List<String> _tags = [
    'Oily', 'Dry', 'Tight', 'Calm', 'Breakout', 'Irritated', 'Glowing',
  ];

  int _rating = 3; // 1–5
  final Set<String> _selected = {};
  final TextEditingController _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: kBorder,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                "How does your skin feel today?",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: kDark,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(5, (i) {
                  final selected = _rating == i + 1;
                  final color = _ratingColors[i];
                  return GestureDetector(
                    onTap: () => setState(() => _rating = i + 1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(
                        color: selected ? color.withAlpha(36) : kBackground,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: selected ? color : kBorder,
                          width: selected ? 2 : 1.2,
                        ),
                      ),
                      child: Icon(
                        _ratingIcons[i],
                        size: 28,
                        color: selected ? color : const Color(0xFFB6AACF),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _ratingLabels[_rating - 1],
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: _ratingColors[_rating - 1],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Tags',
                style: TextStyle(fontWeight: FontWeight.w800, color: kDark),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _tags.map((t) {
                  final on = _selected.contains(t);
                  return GestureDetector(
                    onTap: () => setState(() {
                      on ? _selected.remove(t) : _selected.add(t);
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: on ? kPurple : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: on ? kPurple : kBorder),
                      ),
                      child: Text(
                        t,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: on ? Colors.white : kPurple,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _note,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Add a note (optional)',
                  filled: true,
                  fillColor: kBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: kBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: kBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: kPurple, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              GradientButton(
                label: 'Save Check-in',
                icon: Icons.check,
                onPressed: () => Navigator.pop(
                  context,
                  _Log(
                    _fmt(DateTime.now()),
                    _rating,
                    _selected.toList(),
                    _note.text.trim(),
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

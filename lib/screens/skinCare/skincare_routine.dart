import 'package:flutter/material.dart';

import 'skin_care_common.dart';
import 'skincare_recommendations.dart';

class _Step {
  final String title;
  final String description;
  final String duration;
  final IconData icon;
  final bool custom;
  bool done;

  _Step(
    this.title,
    this.description,
    this.duration,
    this.icon, {
    this.custom = false,
    this.done = false,
  });
}

class SkincareRoutineScreen extends StatefulWidget {
  const SkincareRoutineScreen({super.key});

  @override
  State<SkincareRoutineScreen> createState() => _SkincareRoutineScreenState();
}

class _SkincareRoutineScreenState extends State<SkincareRoutineScreen> {
  late final List<_Step> _morning;
  late final List<_Step> _evening;

  @override
  void initState() {
    super.initState();
    _morning = [
      _Step('Cleanse', 'Massage a gentle cleanser on damp skin, then rinse '
          'with lukewarm water.', '60 sec', Icons.cleaning_services_outlined),
      _Step('Toner / Essence', 'Pat a hydrating, alcohol-free toner into '
          'skin with clean hands.', '20 sec', Icons.water_drop_outlined),
      _Step('Serum', 'Apply a few drops of an antioxidant or hydrating '
          'serum, such as vitamin C or hyaluronic acid.', '30 sec',
          Icons.science_outlined),
      _Step('Moisturize', 'Use a moisturizer that suits your skin type to '
          'lock in hydration.', '30 sec', Icons.spa_outlined),
      _Step('Sunscreen', 'Finish with broad-spectrum SPF 30+. Reapply every '
          '2–3 hours outdoors.', '30 sec', Icons.wb_sunny_outlined),
    ];
    _evening = [
      _Step('Remove makeup / sunscreen', 'Use a cleansing balm or micellar '
          'water to melt away the day.', '60 sec', Icons.brush_outlined),
      _Step('Cleanse', 'Follow with your regular gentle cleanser to clean '
          'the skin properly.', '60 sec', Icons.cleaning_services_outlined),
      _Step('Treatment', 'Use a targeted treatment (e.g. gentle exfoliant '
          'or retinol) only 2–3 nights per week.', '30 sec',
          Icons.biotech_outlined),
      _Step('Serum', 'Apply a hydrating or soothing serum to support your '
          'skin barrier overnight.', '30 sec', Icons.science_outlined),
      _Step('Night moisturizer', 'Seal everything in with a nourishing '
          'night cream or gel-cream.', '30 sec', Icons.nights_stay_outlined),
    ];
  }

  String get _tailoredText {
    if (!SkinCareData.assessmentDone) {
      return 'A general routine for all skin types. Take the assessment for '
          'a tailored version.';
    }
    switch (SkinCareData.skinType) {
      case 'Oily':
        return 'Tailored for oily skin: choose gel textures and oil-free formulas.';
      case 'Dry':
        return 'Tailored for dry skin: choose creamy cleansers and richer moisturizers.';
      case 'Sensitive':
        return 'Tailored for sensitive skin: keep it simple, fragrance-free and gentle.';
      case 'Combination':
        return 'Tailored for combination skin: lightweight, balanced textures work best.';
      default:
        return 'Tailored for normal skin: keep it simple and consistent.';
    }
  }

  void _reset() {
    setState(() {
      for (final s in [..._morning, ..._evening]) {
        s.done = false;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Routine progress reset.')),
    );
  }

  Future<void> _addStep(List<_Step> list) async {
    final result = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _AddStepSheet(),
    );
    if (result != null) {
      setState(() {
        list.add(_Step(result[0], result[1], 'Custom', Icons.add_circle_outline,
            custom: true));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: kBackground,
        appBar: skinCareAppBar(
          context,
          'Skincare Routine',
          actions: [
            IconButton(
              tooltip: 'Reset progress',
              icon: const Icon(Icons.restart_alt),
              onPressed: _reset,
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(22, 18, 22, 4),
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: kBorder),
                      boxShadow: const [
                        BoxShadow(
                          color: kShadow,
                          blurRadius: 18,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: TabBar(
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: kPurple,
                      indicator: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [kPurple, kLightPurple],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      tabs: const [
                        Tab(
                          height: 44,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.wb_sunny_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('Morning',
                                  style: TextStyle(fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        Tab(
                          height: 44,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.nights_stay_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('Evening',
                                  style: TextStyle(fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _period(_morning, 'Morning'),
                        _period(_evening, 'Evening'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _period(List<_Step> steps, String label) {
    final doneCount = steps.where((s) => s.done).length;
    final progress = steps.isEmpty ? 0.0 : doneCount / steps.length;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 30),
      children: [
        // Tailored banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: kTint,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, color: kPurple, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _tailoredText,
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
        const SizedBox(height: 16),

        // Progress
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '$label progress',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: kDark,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$doneCount / ${steps.length} done',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: kPurple,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 350),
                  builder: (context, v, _) => LinearProgressIndicator(
                    value: v,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFEFEAFB),
                    valueColor: const AlwaysStoppedAnimation<Color>(kPurple),
                  ),
                ),
              ),
              if (progress == 1) ...[
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Icon(Icons.celebration_outlined,
                        size: 16, color: Color(0xFF2E9B6A)),
                    SizedBox(width: 6),
                    Text(
                      'Great job! Routine complete.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF2E9B6A),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Steps
        for (int i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _stepCard(steps, i),
          ),

        const SizedBox(height: 4),
        SecondaryButton(
          label: 'Add Custom Step',
          icon: Icons.add,
          onPressed: () => _addStep(steps),
        ),
        const SizedBox(height: 12),
        GradientButton(
          label: 'See Product Recommendations',
          icon: Icons.arrow_forward,
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SkincareRecommendationsScreen(),
            ),
          ),
        ),
        const SizedBox(height: 22),
        const DisclaimerCard(),
      ],
    );
  }

  Widget _stepCard(List<_Step> steps, int i) {
    final s = steps[i];
    return AppCard(
      color: s.done ? const Color(0xFFF6F2FF) : Colors.white,
      onTap: () => setState(() => s.done = !s.done),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                height: 28,
                width: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: s.done ? kPurple : kTint,
                ),
                child: s.done
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                          color: kPurple,
                        ),
                      ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.title,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: kDark,
                          decoration:
                              s.done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    PillChip(s.duration),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  s.description,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.5,
                    color: kMuted,
                  ),
                ),
                if (s.custom)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => setState(() => steps.removeAt(i)),
                      icon: const Icon(Icons.delete_outline,
                          size: 16, color: Color(0xFFD9534F)),
                      label: const Text(
                        'Remove',
                        style: TextStyle(color: Color(0xFFD9534F)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Bottom sheet to add a custom step ─────────────────────
class _AddStepSheet extends StatefulWidget {
  const _AddStepSheet();

  @override
  State<_AddStepSheet> createState() => _AddStepSheetState();
}

class _AddStepSheetState extends State<_AddStepSheet> {
  final _title = TextEditingController();
  final _desc = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String hint) => InputDecoration(
        hintText: hint,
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
      );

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
                'Add custom step',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: kDark,
                ),
              ),
              const SizedBox(height: 16),
              TextField(controller: _title, decoration: _decoration('Step name (e.g. Eye cream)')),
              const SizedBox(height: 12),
              TextField(
                controller: _desc,
                maxLines: 3,
                decoration: _decoration('Short description (optional)'),
              ),
              const SizedBox(height: 18),
              GradientButton(
                label: 'Add Step',
                icon: Icons.check,
                onPressed: () {
                  final title = _title.text.trim();
                  if (title.isEmpty) return;
                  final desc = _desc.text.trim();
                  Navigator.pop(context, [
                    title,
                    desc.isEmpty ? 'Custom step added by you.' : desc,
                  ]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

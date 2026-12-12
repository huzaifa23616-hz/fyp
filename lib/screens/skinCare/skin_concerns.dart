import 'package:flutter/material.dart';

import 'skin_care_common.dart';
import 'ingredient_guide.dart';

class _Concern {
  final String name;
  final IconData icon;
  final String overview;
  final List<String> tips;
  final List<String> ingredients;

  const _Concern(
    this.name,
    this.icon,
    this.overview,
    this.tips,
    this.ingredients,
  );
}

const List<_Concern> _concerns = [
  _Concern(
    'Acne',
    Icons.blur_on,
    'Breakouts can be linked to excess oil, clogged pores, hormones and '
        'stress. Consistency and gentle care matter more than harsh products.',
    [
      'Cleanse twice daily with a gentle cleanser',
      'Avoid picking or squeezing spots',
      'Use non-comedogenic moisturizer and sunscreen',
      'Introduce actives slowly, one at a time',
    ],
    ['Salicylic Acid', 'Niacinamide', 'Azelaic Acid'],
  ),
  _Concern(
    'Dark Spots',
    Icons.contrast,
    'Uneven pigmentation often follows sun exposure, breakouts or irritation '
        'and fades slowly with protection and patience.',
    [
      'Apply SPF 30+ every morning',
      'Be patient: fading takes weeks to months',
      'Avoid picking at blemishes',
      'Use brightening ingredients gently',
    ],
    ['Vitamin C', 'Niacinamide', 'Azelaic Acid'],
  ),
  _Concern(
    'Dryness',
    Icons.opacity,
    'Dryness happens when skin lacks water or natural oils, causing tightness, '
        'roughness or flaking.',
    [
      'Use a creamy, non-foaming cleanser',
      'Moisturize while skin is slightly damp',
      'Avoid very hot showers and face washing',
      'Use a humidifier in dry weather',
    ],
    ['Hyaluronic Acid', 'Ceramides', 'Squalane'],
  ),
  _Concern(
    'Redness',
    Icons.local_fire_department_outlined,
    'Redness can come from irritation, sensitivity or a weakened skin barrier. '
        'Soothing, minimal routines usually help.',
    [
      'Keep your routine short and gentle',
      'Avoid fragrance and harsh scrubs',
      'Use mineral sunscreen',
      'Note triggers such as heat, spicy food or new products',
    ],
    ['Centella Asiatica', 'Ceramides', 'Aloe Vera'],
  ),
  _Concern(
    'Dullness',
    Icons.wb_twilight,
    'Skin can look tired when dead cells build up or when it is dehydrated '
        'or under-protected.',
    [
      'Exfoliate gently 1–2 times per week',
      'Stay hydrated and sleep well',
      'Use an antioxidant serum in the morning',
      'Never skip sunscreen',
    ],
    ['Vitamin C', 'Glycolic Acid', 'Hyaluronic Acid'],
  ),
  _Concern(
    'Fine Lines',
    Icons.timeline,
    'Fine lines develop naturally over time and are influenced by sun '
        'exposure, hydration and lifestyle.',
    [
      'Protect skin from the sun daily',
      'Introduce retinol slowly (2–3 nights a week)',
      'Keep skin well hydrated',
      'Avoid smoking and excess sun',
    ],
    ['Retinol', 'Peptides', 'Vitamin C'],
  ),
  _Concern(
    'Large Pores',
    Icons.grain,
    'Pore size is largely genetic, but oil and debris can make pores look '
        'more visible.',
    [
      'Cleanse gently and consistently',
      'Use a BHA 1–2 times per week if suitable',
      'Remove makeup and sunscreen every night',
      'Choose lightweight, non-comedogenic products',
    ],
    ['Salicylic Acid', 'Niacinamide', 'Retinol'],
  ),
  _Concern(
    'Excess Oil',
    Icons.water_drop_outlined,
    'Oiliness varies with genetics, hormones, climate and skincare habits. '
        'The aim is balance, not removing all oil.',
    [
      'Do not over-wash or over-scrub',
      'Do not skip moisturizer',
      'Use gel or oil-free textures',
      'Blot gently during the day',
    ],
    ['Niacinamide', 'Salicylic Acid', 'Zinc PCA'],
  ),
];

const List<String> _severityLabels = ['Mild', 'Moderate', 'Severe'];
const List<Color> _severityColors = [
  Color(0xFF2E9B6A),
  Color(0xFFE09A1A),
  Color(0xFFD9534F),
];

class SkinConcernsScreen extends StatefulWidget {
  const SkinConcernsScreen({super.key});

  @override
  State<SkinConcernsScreen> createState() => _SkinConcernsScreenState();
}

class _SkinConcernsScreenState extends State<SkinConcernsScreen> {
  late final Set<String> _selected;
  final Map<String, double> _severity = {};

  @override
  void initState() {
    super.initState();
    _selected = SkinCareData.selectedConcerns.toSet();
  }

  void _toggle(String name) {
    setState(() {
      if (_selected.contains(name)) {
        _selected.remove(name);
      } else {
        _selected.add(name);
        _severity.putIfAbsent(name, () => 0);
      }
    });
  }

  void _save() {
    SkinCareData.selectedConcerns = _selected.toList();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _selected.isEmpty
              ? 'No concerns selected.'
              : '${_selected.length} concern${_selected.length == 1 ? '' : 's'} saved.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = _concerns.where((c) => _selected.contains(c.name)).toList();

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Skin Concerns'),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
              children: [
                const FadeSlideIn(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What would you like to improve?',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: kPurple,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Select one or more concerns to see tailored tips and helpful ingredients.',
                        style: TextStyle(fontSize: 13, height: 1.5, color: kMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                FadeSlideIn(
                  order: 1,
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.4,
                    children: _concerns.map(_concernTile).toList(),
                  ),
                ),

                const SizedBox(height: 26),
                SectionTitle(
                  active.isEmpty
                      ? 'Your concerns'
                      : 'Your concerns (${active.length})',
                ),
                const SizedBox(height: 14),

                if (active.isEmpty)
                  AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                    child: Column(
                      children: const [
                        Icon(Icons.touch_app_outlined, size: 38, color: kMuted),
                        SizedBox(height: 10),
                        Text(
                          'Nothing selected yet',
                          style: TextStyle(fontWeight: FontWeight.w700, color: kDark),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Tap a concern above to get started.',
                          style: TextStyle(fontSize: 12.5, color: kMuted),
                        ),
                      ],
                    ),
                  )
                else
                  for (final c in active)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _detailCard(c),
                    ),

                const SizedBox(height: 6),
                GradientButton(
                  label: 'Save My Concerns',
                  icon: Icons.check,
                  onPressed: _save,
                ),
                const SizedBox(height: 12),
                SecondaryButton(
                  label: 'Explore Ingredient Guide',
                  icon: Icons.science_outlined,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const IngredientGuideScreen()),
                  ),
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

  Widget _concernTile(_Concern c) {
    final selected = _selected.contains(c.name);
    return GestureDetector(
      onTap: () => _toggle(c.name),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(colors: [kPurple, kLightPurple])
              : null,
          color: selected ? null : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? kPurple : kBorder, width: 1.3),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x4D5636B5),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(c.icon, size: 22, color: selected ? Colors.white : kPurple),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                c.name,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : kDark,
                ),
              ),
            ),
            if (selected)
              const Icon(Icons.check_circle, size: 18, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _detailCard(_Concern c) {
    final level = (_severity[c.name] ?? 0).round();
    final color = _severityColors[level];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconBadge(c.icon, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  c.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: kDark,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Remove',
                icon: const Icon(Icons.close, color: kMuted, size: 20),
                onPressed: () => _toggle(c.name),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            c.overview,
            style: const TextStyle(fontSize: 12.5, height: 1.55, color: kMuted),
          ),
          const SizedBox(height: 16),

          // Severity slider
          Row(
            children: [
              const Text(
                'How severe is it?',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kDark,
                ),
              ),
              const Spacer(),
              PillChip(
                _severityLabels[level],
                background: color.withAlpha(30),
                foreground: color,
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: color,
              thumbColor: color,
              inactiveTrackColor: const Color(0xFFEFEAFB),
              overlayColor: color.withAlpha(30),
              trackHeight: 5,
            ),
            child: Slider(
              value: (_severity[c.name] ?? 0),
              min: 0,
              max: 2,
              divisions: 2,
              onChanged: (v) => setState(() => _severity[c.name] = v),
            ),
          ),

          if (level == 2)
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0EF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF5C6C3)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 18, color: Color(0xFFD9534F)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Severe or persistent concerns should be checked by a '
                      'dermatologist rather than managed with skincare alone.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.45,
                        color: Color(0xFF9A3B37),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const Text(
            'Helpful tips',
            style: TextStyle(fontWeight: FontWeight.w800, color: kDark),
          ),
          const SizedBox(height: 10),
          for (final t in c.tips) BulletLine(t),
          const SizedBox(height: 6),
          const Text(
            'Ingredients to look for',
            style: TextStyle(fontWeight: FontWeight.w800, color: kDark),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: c.ingredients.map((i) => PillChip(i)).toList(),
          ),
        ],
      ),
    );
  }
}

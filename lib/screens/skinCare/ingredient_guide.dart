import 'package:flutter/material.dart';

import 'ingredient_compatibility.dart';
import 'skin_care_common.dart';

class _Ingredient {
  final String name;
  final List<String> categories;
  final String summary;
  final String bestFor;
  final String tips;
  final String avoid;
  final int caution; // 0 = gentle, 1 = moderate, 2 = use with care

  const _Ingredient({
    required this.name,
    required this.categories,
    required this.summary,
    required this.bestFor,
    required this.tips,
    required this.avoid,
    required this.caution,
  });
}

const List<String> _filters = [
  'All',
  'Hydrating',
  'Brightening',
  'Exfoliating',
  'Anti-aging',
  'Soothing',
  'Acne Care',
  'Protection',
];

const List<String> _cautionLabels = ['Gentle', 'Moderate', 'Use with care'];
const List<Color> _cautionColors = [
  Color(0xFF2E9B6A),
  Color(0xFFE09A1A),
  Color(0xFFD9534F),
];

const List<_Ingredient> _ingredients = [
  _Ingredient(
    name: 'Hyaluronic Acid',
    categories: ['Hydrating'],
    summary: 'A humectant that attracts and holds water in the skin, '
        'giving a plump, hydrated look.',
    bestFor: 'All skin types, especially dry or dehydrated skin.',
    tips: 'Apply on slightly damp skin and seal with a moisturizer.',
    avoid: 'Rarely an issue. Always follow with a moisturizer.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Niacinamide',
    categories: ['Brightening', 'Acne Care'],
    summary: 'A form of vitamin B3 that helps balance oil, support the skin '
        'barrier and improve the look of uneven tone and pores.',
    bestFor: 'Oily, combination and blemish-prone skin.',
    tips: 'Start with 2–5% once daily and increase gradually.',
    avoid: 'Some people flush at high concentrations; reduce use if so.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Vitamin C',
    categories: ['Brightening', 'Anti-aging', 'Protection'],
    summary: 'An antioxidant that helps protect against environmental '
        'damage and brighten the look of dull or uneven skin.',
    bestFor: 'Normal, dry and combination skin; dullness and dark spots.',
    tips: 'Use in the morning under sunscreen. Store away from light and heat.',
    avoid: 'May sting sensitive skin. Introduce slowly.',
    caution: 1,
  ),
  _Ingredient(
    name: 'Retinol',
    categories: ['Anti-aging', 'Acne Care'],
    summary: 'A vitamin A derivative that supports skin renewal and helps '
        'with fine lines, texture and breakouts.',
    bestFor: 'Experienced users with normal, oily or mature skin.',
    tips: 'Use at night 2–3 times per week, start low, and always wear '
        'sunscreen the next day.',
    avoid: 'Not for use during pregnancy unless a doctor advises. Avoid '
        'combining with strong acids.',
    caution: 2,
  ),
  _Ingredient(
    name: 'Salicylic Acid (BHA)',
    categories: ['Exfoliating', 'Acne Care'],
    summary: 'An oil-soluble acid that cleans inside pores and helps with '
        'blackheads and congestion.',
    bestFor: 'Oily and combination skin with clogged pores.',
    tips: 'Begin 2–3 times a week and moisturize afterwards.',
    avoid: 'Can dry out or irritate; avoid mixing with retinol on the same night.',
    caution: 1,
  ),
  _Ingredient(
    name: 'Glycolic Acid (AHA)',
    categories: ['Exfoliating', 'Brightening'],
    summary: 'A water-soluble acid that gently removes dead surface cells to '
        'improve texture and glow.',
    bestFor: 'Normal and combination skin with dullness or rough texture.',
    tips: 'Use 1–2 times a week at night and use sunscreen daily.',
    avoid: 'Increases sun sensitivity. Not ideal for very sensitive skin.',
    caution: 2,
  ),
  _Ingredient(
    name: 'Ceramides',
    categories: ['Hydrating', 'Soothing'],
    summary: 'Skin-identical lipids that help restore and support the skin '
        'barrier.',
    bestFor: 'Dry, sensitive and irritated skin.',
    tips: 'Look for them in moisturizers and use morning and night.',
    avoid: 'Generally very well tolerated.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Centella Asiatica',
    categories: ['Soothing'],
    summary: 'A calming plant extract (cica) often used to comfort redness '
        'and support healing skin.',
    bestFor: 'Sensitive, reactive and redness-prone skin.',
    tips: 'Great in toners, serums and creams after cleansing.',
    avoid: 'Rarely irritating; patch test if you are very reactive.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Azelaic Acid',
    categories: ['Brightening', 'Acne Care', 'Soothing'],
    summary: 'A multi-tasking acid that helps with breakouts, redness and '
        'post-blemish marks.',
    bestFor: 'Acne-prone, redness-prone skin and uneven tone.',
    tips: 'Start once daily and build up as skin adjusts.',
    avoid: 'Mild tingling can occur at first.',
    caution: 1,
  ),
  _Ingredient(
    name: 'Zinc Oxide',
    categories: ['Protection', 'Soothing'],
    summary: 'A mineral UV filter that sits on top of the skin and offers '
        'broad-spectrum sun protection.',
    bestFor: 'Sensitive skin and anyone who prefers mineral sunscreen.',
    tips: 'Apply generously and blend well to reduce white cast.',
    avoid: 'Can leave a white cast on deeper skin tones if not blended.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Peptides',
    categories: ['Anti-aging', 'Hydrating'],
    summary: 'Short chains of amino acids that support skin firmness and '
        'a smoother look over time.',
    bestFor: 'Mature or early-aging skin; good with most routines.',
    tips: 'Use in serums or moisturizers; results build with consistent use.',
    avoid: 'Generally gentle and well tolerated.',
    caution: 0,
  ),
  _Ingredient(
    name: 'Aloe Vera',
    categories: ['Soothing', 'Hydrating'],
    summary: 'A cooling, lightweight hydrator often used after sun '
        'exposure or to calm irritated skin.',
    bestFor: 'Most skin types, especially oily and irritated skin.',
    tips: 'Look for fragrance-free gels.',
    avoid: 'Rarely, some people are allergic; patch test first.',
    caution: 0,
  ),
];

class IngredientGuideScreen extends StatefulWidget {
  const IngredientGuideScreen({super.key});

  @override
  State<IngredientGuideScreen> createState() => _IngredientGuideScreenState();
}

class _IngredientGuideScreenState extends State<IngredientGuideScreen> {
  final TextEditingController _search = TextEditingController();
  String _filter = 'All';
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_Ingredient> get _results {
    return _ingredients.where((i) {
      final matchesFilter = _filter == 'All' || i.categories.contains(_filter);
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          i.name.toLowerCase().contains(q) ||
          i.summary.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Ingredient Guide'),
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
                        'Know what goes on your skin',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: kPurple,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Search popular skincare ingredients and learn what '
                            'they do, who they suit and how to use them.',
                        style: TextStyle(fontSize: 13, height: 1.5, color: kMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Search
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: kShadow,
                        blurRadius: 16,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _search,
                    onChanged: (v) => setState(() => _query = v.trim()),
                    decoration: InputDecoration(
                      hintText: 'Search ingredients...',
                      prefixIcon: const Icon(Icons.search, color: kPurple),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                        icon: const Icon(Icons.close, color: kMuted),
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: kBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: kBorder),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: kPurple, width: 1.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Filter chips
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final f = _filters[i];
                      final selected = f == _filter;
                      return GestureDetector(
                        onTap: () => setState(() => _filter = f),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: selected
                                ? const LinearGradient(colors: [kPurple, kLightPurple])
                                : null,
                            color: selected ? null : Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: selected ? kPurple : kBorder),
                          ),
                          child: Text(
                            f,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: selected ? Colors.white : kPurple,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),

                SectionTitle(
                  '${results.length} ingredient${results.length == 1 ? '' : 's'}',
                ),
                const SizedBox(height: 14),

                if (results.isEmpty)
                  AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                    child: Column(
                      children: const [
                        Icon(Icons.search_off, size: 40, color: kMuted),
                        SizedBox(height: 10),
                        Text(
                          'No ingredients found',
                          style: TextStyle(fontWeight: FontWeight.w700, color: kDark),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Try a different name or category.',
                          style: TextStyle(fontSize: 12.5, color: kMuted),
                        ),
                      ],
                    ),
                  )
                else
                  for (final i in results)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _ingredientCard(i),
                    ),

                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: kTint,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.tips_and_updates_outlined, color: kPurple, size: 24),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Introduce only one new active at a time, patch test '
                              'behind your ear or on your inner arm for 24 hours, '
                              'and always use sunscreen during the day.',
                          style: TextStyle(fontSize: 12.5, height: 1.5, color: kDark),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SecondaryButton(
                  label: 'Check Ingredient Compatibility',
                  icon: Icons.compare_arrows_rounded,
                  onPressed: () => IngredientCompatibility.open(context),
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

  Widget _ingredientCard(_Ingredient i) {
    final color = _cautionColors[i.caution];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kBorder),
        boxShadow: const [
          BoxShadow(color: kShadow, blurRadius: 22, offset: Offset(0, 10)),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          iconColor: kPurple,
          collapsedIconColor: kPurple,
          leading: const IconBadge(Icons.science_outlined, size: 44),
          title: Text(
            i.name,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: kDark,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                PillChip(
                  _cautionLabels[i.caution],
                  background: color.withAlpha(30),
                  foreground: color,
                ),
                ...i.categories.map((c) => PillChip(c)),
              ],
            ),
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              i.summary,
              style: const TextStyle(fontSize: 13, height: 1.55, color: kMuted),
            ),
            const SizedBox(height: 14),
            _detail(Icons.face_outlined, 'Best for', i.bestFor),
            _detail(Icons.tips_and_updates_outlined, 'How to use', i.tips),
            _detail(Icons.warning_amber_rounded, 'Keep in mind', i.avoid),
          ],
        ),
      ),
    );
  }

  Widget _detail(IconData icon, String label, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: kPurple),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: kDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  text,
                  style: const TextStyle(fontSize: 12.5, height: 1.5, color: kMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

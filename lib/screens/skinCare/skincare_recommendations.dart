import 'package:flutter/material.dart';

import 'skin_care_common.dart';
import 'ingredient_guide.dart';

class _Product {
  final String name;
  final String category;
  final String price; // Budget / Mid-range / Premium
  final String why;
  final String howToUse;
  final String caution;
  final List<String> ingredients;
  final List<String> suitable;
  bool saved;

  _Product({
    required this.name,
    required this.category,
    required this.price,
    required this.why,
    required this.howToUse,
    required this.caution,
    required this.ingredients,
    required this.suitable,
    this.saved = false,
  });
}

const List<String> _categories = [
  'All',
  'Cleanser',
  'Toner',
  'Serum',
  'Moisturizer',
  'Sunscreen',
  'Saved',
];

IconData _categoryIcon(String c) {
  switch (c) {
    case 'Cleanser':
      return Icons.cleaning_services_outlined;
    case 'Toner':
      return Icons.water_drop_outlined;
    case 'Serum':
      return Icons.science_outlined;
    case 'Moisturizer':
      return Icons.spa_outlined;
    case 'Sunscreen':
      return Icons.wb_sunny_outlined;
    default:
      return Icons.star_outline;
  }
}

class SkincareRecommendationsScreen extends StatefulWidget {
  const SkincareRecommendationsScreen({super.key});

  @override
  State<SkincareRecommendationsScreen> createState() =>
      _SkincareRecommendationsScreenState();
}

class _SkincareRecommendationsScreenState
    extends State<SkincareRecommendationsScreen> {
  String _category = 'All';
  bool _forMyType = false;

  // Generic product types as sample data. No brands are endorsed.
  final List<_Product> _products = [
    _Product(
      name: 'Gentle Gel Cleanser',
      category: 'Cleanser',
      price: 'Budget',
      why: 'A light gel that removes excess oil without stripping the skin.',
      howToUse: 'Massage onto damp skin for 60 seconds, then rinse. Use morning and evening.',
      caution: 'Stop use if you notice stinging or persistent dryness.',
      ingredients: ['Glycerin', 'Salicylic Acid (low %)', 'Panthenol'],
      suitable: ['Oily', 'Combination'],
    ),
    _Product(
      name: 'Creamy Hydrating Cleanser',
      category: 'Cleanser',
      price: 'Mid-range',
      why: 'A non-foaming cream that cleanses while keeping moisture in.',
      howToUse: 'Apply to damp or dry skin, massage gently and rinse with lukewarm water.',
      caution: 'Rinse thoroughly to avoid residue.',
      ingredients: ['Ceramides', 'Glycerin', 'Squalane'],
      suitable: ['Dry', 'Sensitive', 'Normal'],
    ),
    _Product(
      name: 'Soothing Centella Toner',
      category: 'Toner',
      price: 'Budget',
      why: 'A calming, alcohol-free toner that helps comfort reactive skin.',
      howToUse: 'Pat a few drops into clean skin after cleansing.',
      caution: 'Patch test first if you have very reactive skin.',
      ingredients: ['Centella Asiatica', 'Panthenol', 'Glycerin'],
      suitable: ['Sensitive', 'Dry', 'Combination'],
    ),
    _Product(
      name: 'Niacinamide 5% Serum',
      category: 'Serum',
      price: 'Budget',
      why: 'Helps balance oil, refine the look of pores and even skin tone.',
      howToUse: 'Apply 3–4 drops to clean skin, before moisturizer, once or twice daily.',
      caution: 'Start every other day if your skin is sensitive.',
      ingredients: ['Niacinamide', 'Zinc PCA', 'Hyaluronic Acid'],
      suitable: ['Oily', 'Combination', 'Normal'],
    ),
    _Product(
      name: 'Hyaluronic Acid Hydration Serum',
      category: 'Serum',
      price: 'Mid-range',
      why: 'Draws water into the skin for a plump, hydrated look.',
      howToUse: 'Apply on slightly damp skin, then seal with a moisturizer.',
      caution: 'Always follow with moisturizer to lock in hydration.',
      ingredients: ['Hyaluronic Acid', 'Glycerin', 'Panthenol'],
      suitable: ['Dry', 'Normal', 'Sensitive', 'Combination'],
    ),
    _Product(
      name: 'Oil-Free Gel Moisturizer',
      category: 'Moisturizer',
      price: 'Budget',
      why: 'Lightweight hydration that absorbs quickly and does not feel greasy.',
      howToUse: 'Apply a pea-sized amount to face and neck morning and night.',
      caution: 'Discontinue if you notice breakouts or irritation.',
      ingredients: ['Hyaluronic Acid', 'Niacinamide', 'Aloe Vera'],
      suitable: ['Oily', 'Combination', 'Normal'],
    ),
    _Product(
      name: 'Rich Barrier Repair Cream',
      category: 'Moisturizer',
      price: 'Mid-range',
      why: 'A nourishing cream that supports a dry or stressed skin barrier.',
      howToUse: 'Apply generously at night, or morning and night in dry weather.',
      caution: 'Avoid if you are allergic to any listed ingredient.',
      ingredients: ['Ceramides', 'Shea Butter', 'Squalane'],
      suitable: ['Dry', 'Sensitive'],
    ),
    _Product(
      name: 'Lightweight Fluid Sunscreen SPF 50',
      category: 'Sunscreen',
      price: 'Mid-range',
      why: 'Broad-spectrum protection in a fast-absorbing, non-greasy texture.',
      howToUse: 'Apply two finger-lengths as the last morning step; reapply every 2–3 hours outdoors.',
      caution: 'Wash off thoroughly each evening.',
      ingredients: ['UVA/UVB filters', 'Vitamin E', 'Glycerin'],
      suitable: ['Oily', 'Combination', 'Normal', 'Dry'],
    ),
    _Product(
      name: 'Mineral Sunscreen SPF 30+',
      category: 'Sunscreen',
      price: 'Premium',
      why: 'A gentle, mineral-based option often preferred by sensitive skin.',
      howToUse: 'Apply evenly as the final morning step and reapply when outdoors.',
      caution: 'May leave a slight white cast; blend well.',
      ingredients: ['Zinc Oxide', 'Squalane', 'Vitamin E'],
      suitable: ['Sensitive', 'Dry', 'Normal'],
    ),
  ];

  List<_Product> get _filtered {
    return _products.where((p) {
      if (_category == 'Saved' && !p.saved) return false;
      if (_category != 'All' && _category != 'Saved' && p.category != _category) {
        return false;
      }
      if (_forMyType &&
          SkinCareData.assessmentDone &&
          !p.suitable.contains(SkinCareData.skinType)) {
        return false;
      }
      return true;
    }).toList();
  }

  void _showDetails(_Product p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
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
                Row(
                  children: [
                    IconBadge(_categoryIcon(p.category), size: 52),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: kDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            children: [PillChip(p.category), PillChip(p.price)],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  p.why,
                  style: const TextStyle(fontSize: 13.5, height: 1.55, color: kMuted),
                ),
                const SizedBox(height: 18),
                const Text('Key ingredients',
                    style: TextStyle(fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: p.ingredients.map((i) => PillChip(i)).toList(),
                ),
                const SizedBox(height: 18),
                const Text('How to use',
                    style: TextStyle(fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 6),
                Text(
                  p.howToUse,
                  style: const TextStyle(fontSize: 13, height: 1.5, color: kMuted),
                ),
                const SizedBox(height: 18),
                const Text('Good for',
                    style: TextStyle(fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: p.suitable
                      .map((s) => PillChip(
                            '$s skin',
                            background: const Color(0xFFE6F6EE),
                            foreground: const Color(0xFF2E9B6A),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 18),
                DisclaimerCard(text: 'Caution: ${p.caution} Patch test new products before regular use.'),
                const SizedBox(height: 20),
                GradientButton(
                  label: p.saved ? 'Remove from Saved' : 'Save Product',
                  icon: p.saved ? Icons.bookmark_remove_outlined : Icons.bookmark_add_outlined,
                  onPressed: () {
                    setState(() => p.saved = !p.saved);
                    setSheet(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    final savedCount = _products.where((p) => p.saved).length;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Recommendations'),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 30),
              children: [
                // Header
                FadeSlideIn(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kPurple, kLightPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.auto_awesome, color: Colors.white, size: 28),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                SkinCareData.assessmentDone
                                    ? 'Picked for ${SkinCareData.skinType} skin'
                                    : 'Suggestions for all skin types',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Sample product types. No brands are endorsed.',
                                style: TextStyle(color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Category chips
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final c = _categories[i];
                      final selected = c == _category;
                      return GestureDetector(
                        onTap: () => setState(() => _category = c),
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
                            c == 'Saved' ? 'Saved ($savedCount)' : c,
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
                const SizedBox(height: 14),

                // For my skin type toggle
                AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.face_outlined, color: kPurple, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Only show for my skin type',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: kDark,
                                fontSize: 13.5,
                              ),
                            ),
                            Text(
                              SkinCareData.assessmentDone
                                  ? 'Current: ${SkinCareData.skinType} skin'
                                  : 'Take the assessment to enable',
                              style: const TextStyle(fontSize: 11.5, color: kMuted),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _forMyType && SkinCareData.assessmentDone,
                        activeColor: kPurple,
                        onChanged: SkinCareData.assessmentDone
                            ? (v) => setState(() => _forMyType = v)
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                SectionTitle('${list.length} product${list.length == 1 ? '' : 's'}'),
                const SizedBox(height: 14),

                if (list.isEmpty)
                  AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                    child: Column(
                      children: const [
                        Icon(Icons.search_off, size: 40, color: kMuted),
                        SizedBox(height: 10),
                        Text(
                          'No products match your filters',
                          style: TextStyle(fontWeight: FontWeight.w700, color: kDark),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Try another category or turn off the filter.',
                          style: TextStyle(fontSize: 12.5, color: kMuted),
                        ),
                      ],
                    ),
                  )
                else
                  for (final p in list)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _productCard(p),
                    ),

                const SizedBox(height: 8),
                SecondaryButton(
                  label: 'Learn About Ingredients',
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

  Widget _productCard(_Product p) {
    return AppCard(
      onTap: () => _showDetails(p),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconBadge(_categoryIcon(p.category)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: kDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: [PillChip(p.category), PillChip(p.price)],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: p.saved ? 'Remove from saved' : 'Save',
                icon: Icon(
                  p.saved ? Icons.bookmark : Icons.bookmark_border,
                  color: kPurple,
                ),
                onPressed: () => setState(() => p.saved = !p.saved),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            p.why,
            style: const TextStyle(fontSize: 12.5, height: 1.5, color: kMuted),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Key: ${p.ingredients.take(2).join(', ')}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: kPurple,
                  ),
                ),
              ),
              const Text(
                'Details',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: kPurple,
                ),
              ),
              const Icon(Icons.chevron_right, size: 18, color: kPurple),
            ],
          ),
        ],
      ),
    );
  }
}

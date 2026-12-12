import 'package:flutter/material.dart';

import 'skin_care_common.dart';

enum _Level { good, caution, avoid }

class _Rule {
  final String a;
  final String b;
  final _Level level;
  final String note;

  const _Rule(this.a, this.b, this.level, this.note);
}

class _PairResult {
  final String a;
  final String b;
  final _Level level;
  final String note;

  const _PairResult(this.a, this.b, this.level, this.note);
}

const String _goodNote =
    'These two are generally fine to use together. Introduce new products '
    'one at a time and patch test first.';

const List<String> _ingredients = [
  'Retinol',
  'Vitamin C',
  'Niacinamide',
  'AHA (Glycolic / Lactic)',
  'BHA (Salicylic Acid)',
  'Benzoyl Peroxide',
  'Azelaic Acid',
  'Hyaluronic Acid',
  'Ceramides',
  'Peptides',
];

// Only pairs that need care are listed. Any other pair is treated as
// generally compatible. This is general educational guidance, not medical
// advice.
const List<_Rule> _rules = [
  _Rule(
    'Retinol',
    'AHA (Glycolic / Lactic)',
    _Level.caution,
    'Both exfoliate and can irritate when layered. Use them on alternate '
        'nights.',
  ),
  _Rule(
    'Retinol',
    'BHA (Salicylic Acid)',
    _Level.caution,
    'Both can dry and irritate the skin together. Use them on alternate '
        'nights.',
  ),
  _Rule(
    'Retinol',
    'Vitamin C',
    _Level.caution,
    'Works well in one routine only if separated: vitamin C in the morning, '
        'retinol at night.',
  ),
  _Rule(
    'Retinol',
    'Benzoyl Peroxide',
    _Level.avoid,
    'Benzoyl peroxide can break down retinol and both can be very drying. '
        'Use them at different times of day or on different days.',
  ),
  _Rule(
    'Retinol',
    'Azelaic Acid',
    _Level.caution,
    'Can be irritating together, especially at first. Start slowly and use '
        'on different days.',
  ),
  _Rule(
    'Vitamin C',
    'AHA (Glycolic / Lactic)',
    _Level.caution,
    'Both are acidic and may sting or irritate. Use them at different times '
        'of day.',
  ),
  _Rule(
    'Vitamin C',
    'BHA (Salicylic Acid)',
    _Level.caution,
    'Both are acidic and may sting or irritate. Use them at different times '
        'of day.',
  ),
  _Rule(
    'Vitamin C',
    'Benzoyl Peroxide',
    _Level.caution,
    'Benzoyl peroxide can oxidise vitamin C and make it less effective. Use '
        'them at different times of day.',
  ),
  _Rule(
    'Vitamin C',
    'Peptides',
    _Level.caution,
    'Acidic vitamin C may reduce how well some peptides work. Use them at '
        'different times of day.',
  ),
  _Rule(
    'AHA (Glycolic / Lactic)',
    'BHA (Salicylic Acid)',
    _Level.caution,
    'Using both can over-exfoliate and damage the skin barrier. Choose one, '
        'or alternate days.',
  ),
  _Rule(
    'AHA (Glycolic / Lactic)',
    'Benzoyl Peroxide',
    _Level.caution,
    'Together they can cause dryness and irritation. Use them on different '
        'days.',
  ),
  _Rule(
    'BHA (Salicylic Acid)',
    'Benzoyl Peroxide',
    _Level.caution,
    'Together they can cause dryness and irritation. Use them on different '
        'days.',
  ),
  _Rule(
    'AHA (Glycolic / Lactic)',
    'Peptides',
    _Level.caution,
    'Strong acids may reduce how well peptides work. Use them at different '
        'times of day.',
  ),
  _Rule(
    'BHA (Salicylic Acid)',
    'Peptides',
    _Level.caution,
    'Strong acids may reduce how well peptides work. Use them at different '
        'times of day.',
  ),
  _Rule(
    'Benzoyl Peroxide',
    'Peptides',
    _Level.caution,
    'Benzoyl peroxide may break down peptides. Use them at different times '
        'of day.',
  ),
  _Rule(
    'AHA (Glycolic / Lactic)',
    'Azelaic Acid',
    _Level.caution,
    'Both can irritate, especially on sensitive skin. Use them on different '
        'days.',
  ),
  _Rule(
    'BHA (Salicylic Acid)',
    'Azelaic Acid',
    _Level.caution,
    'Both can irritate, especially on sensitive skin. Use them on different '
        'days.',
  ),
  _Rule(
    'Benzoyl Peroxide',
    'Azelaic Acid',
    _Level.caution,
    'Together they can be drying. Use them at different times of day.',
  ),
];

/// Ingredient Compatibility Checker (Skin Care module, frontend-only).
class IngredientCompatibility extends StatefulWidget {
  const IngredientCompatibility({super.key});

  /// Convenience helper for opening this screen from any button.
  static void open(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const IngredientCompatibility(),
      ),
    );
  }

  @override
  State<IngredientCompatibility> createState() =>
      _IngredientCompatibilityState();
}

class _IngredientCompatibilityState extends State<IngredientCompatibility> {
  final Set<String> _selected = <String>{};

  List<_PairResult> _results() {
    final chosen = _ingredients.where(_selected.contains).toList();
    final results = <_PairResult>[];
    for (var i = 0; i < chosen.length; i++) {
      for (var j = i + 1; j < chosen.length; j++) {
        final a = chosen[i];
        final b = chosen[j];
        _Rule? match;
        for (final r in _rules) {
          if ((r.a == a && r.b == b) || (r.a == b && r.b == a)) {
            match = r;
            break;
          }
        }
        results.add(
          match == null
              ? _PairResult(a, b, _Level.good, _goodNote)
              : _PairResult(a, b, match.level, match.note),
        );
      }
    }
    return results;
  }

  _Level _worst(List<_PairResult> results) {
    var worst = _Level.good;
    for (final r in results) {
      if (r.level == _Level.avoid) return _Level.avoid;
      if (r.level == _Level.caution) worst = _Level.caution;
    }
    return worst;
  }

  Color _levelColor(_Level level) {
    switch (level) {
      case _Level.good:
        return const Color(0xFF2E9E6B);
      case _Level.caution:
        return const Color(0xFFB7791F);
      case _Level.avoid:
        return const Color(0xFFD64545);
    }
  }

  Color _levelBackground(_Level level) {
    switch (level) {
      case _Level.good:
        return const Color(0xFFE6F6EE);
      case _Level.caution:
        return const Color(0xFFFFF7E6);
      case _Level.avoid:
        return const Color(0xFFFFF1F1);
    }
  }

  String _levelLabel(_Level level) {
    switch (level) {
      case _Level.good:
        return 'Compatible';
      case _Level.caution:
        return 'Use with care';
      case _Level.avoid:
        return 'Keep apart';
    }
  }

  IconData _levelIcon(_Level level) {
    switch (level) {
      case _Level.good:
        return Icons.check_circle_rounded;
      case _Level.caution:
        return Icons.error_outline_rounded;
      case _Level.avoid:
        return Icons.block_rounded;
    }
  }

  String _verdictText(_Level level) {
    switch (level) {
      case _Level.good:
        return 'These ingredients look good together.';
      case _Level.caution:
        return 'Some of these need care. Follow the tips below.';
      case _Level.avoid:
        return 'Some of these should not be used in the same routine.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _results();
    final worst = _worst(results);
    final sensitiveTip = SkinCareData.assessmentDone &&
        SkinCareData.skinType == 'Sensitive' &&
        worst != _Level.good;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Ingredient Checker'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          const FadeSlideIn(
            order: 0,
            child: AppCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconBadge(Icons.compare_arrows_rounded),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Choose two or more skincare ingredients to see '
                      'whether they work well together in your routine.',
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.5,
                        color: kMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          SectionTitle(
            'Choose ingredients',
            actionLabel: _selected.isEmpty ? null : 'Clear',
            onAction: () => setState(_selected.clear),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _ingredients.map((name) {
              final selected = _selected.contains(name);
              return FilterChip(
                label: Text(name),
                selected: selected,
                showCheckmark: false,
                selectedColor: kPurple,
                backgroundColor: Colors.white,
                side: const BorderSide(color: kBorder),
                labelStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : kDark,
                ),
                onSelected: (value) {
                  setState(() {
                    if (value) {
                      _selected.add(name);
                    } else {
                      _selected.remove(name);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 22),

          if (_selected.length < 2)
            const AppCard(
              child: Row(
                children: [
                  Icon(Icons.touch_app_outlined, color: kLightPurple),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Select at least two ingredients to see the result.',
                      style: TextStyle(fontSize: 13, color: kMuted),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            // Overall verdict
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _levelBackground(worst),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _levelColor(worst)),
              ),
              child: Row(
                children: [
                  Icon(_levelIcon(worst), color: _levelColor(worst), size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _verdictText(worst),
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: _levelColor(worst),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (sensitiveTip) ...[
              const SizedBox(height: 12),
              const AppCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.spa_outlined, color: kPurple),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Your skin type is Sensitive, so introduce these '
                        'one at a time and patch test before using them.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: kMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            SectionTitle('Results (${results.length})'),
            const SizedBox(height: 12),
            ...results.asMap().entries.map((entry) {
              final r = entry.value;
              return Padding(
                key: ValueKey('${r.a}|${r.b}'),
                padding: const EdgeInsets.only(bottom: 12),
                child: FadeSlideIn(
                  order: entry.key,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                '${r.a} + ${r.b}',
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                  color: kDark,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            PillChip(
                              _levelLabel(r.level),
                              background: _levelBackground(r.level),
                              foreground: _levelColor(r.level),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          r.note,
                          style: const TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: kMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],

          const SizedBox(height: 10),
          if (_selected.isNotEmpty) ...[
            SecondaryButton(
              label: 'Clear Selection',
              icon: Icons.refresh_rounded,
              onPressed: () => setState(_selected.clear),
            ),
            const SizedBox(height: 16),
          ],
          const DisclaimerCard(
            text: 'Compatibility tips are general guidance only and may not '
                'suit every skin. Always patch test new products, and ask a '
                'dermatologist if you use prescription treatments or have '
                'sensitive or irritated skin.',
          ),
        ],
      ),
    );
  }
}

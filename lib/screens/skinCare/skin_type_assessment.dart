import 'package:flutter/material.dart';

import 'skin_care_common.dart';
import 'skin_type_results.dart';

class _Option {
  final String label;
  final String type; // Oily, Dry, Normal, Combination, Sensitive
  const _Option(this.label, this.type);
}

class _Question {
  final String text;
  final String hint;
  final IconData icon;
  final List<_Option> options;
  const _Question(this.text, this.hint, this.icon, this.options);
}

const List<_Question> _questions = [
  _Question(
    'How does your skin feel about an hour after cleansing, with no products applied?',
    'Think about how it feels on a normal day.',
    Icons.cleaning_services_outlined,
    [
      _Option('Tight, rough or flaky', 'Dry'),
      _Option('Comfortable and balanced', 'Normal'),
      _Option('Oily on forehead & nose, comfortable on cheeks', 'Combination'),
      _Option('Shiny or greasy all over', 'Oily'),
      _Option('Itchy, red or stinging', 'Sensitive'),
    ],
  ),
  _Question(
    'By midday, how do your forehead and nose look?',
    'Without blotting or touching up.',
    Icons.wb_sunny_outlined,
    [
      _Option('Shiny and greasy', 'Oily'),
      _Option('Slightly shiny, only in the T-zone', 'Combination'),
      _Option('Matte and comfortable', 'Normal'),
      _Option('Dull with dry patches', 'Dry'),
    ],
  ),
  _Question(
    'How would you describe your pores?',
    'Look closely at your nose and cheeks.',
    Icons.zoom_in,
    [
      _Option('Large and visible all over', 'Oily'),
      _Option('Visible on nose and cheeks only', 'Combination'),
      _Option('Small and barely visible', 'Normal'),
      _Option('Almost invisible, skin looks thin', 'Dry'),
    ],
  ),
  _Question(
    'How does your skin react to new products?',
    'Think about creams, cleansers or makeup.',
    Icons.science_outlined,
    [
      _Option('Often red, itchy or burning', 'Sensitive'),
      _Option('It sometimes breaks out', 'Oily'),
      _Option('Rarely any reaction', 'Normal'),
      _Option('It feels tight or flaky', 'Dry'),
      _Option('Reacts only in certain areas', 'Combination'),
    ],
  ),
  _Question(
    'How often do you experience breakouts?',
    'Over the last few months.',
    Icons.blur_on,
    [
      _Option('Frequently, across the face', 'Oily'),
      _Option('Occasionally, mostly in the T-zone', 'Combination'),
      _Option('Rarely', 'Normal'),
      _Option('Rarely, but I get rough, dry patches', 'Dry'),
      _Option('Mostly after irritation or new products', 'Sensitive'),
    ],
  ),
  _Question(
    'How does your skin feel in cold or dry weather?',
    'Think about winter or air-conditioned rooms.',
    Icons.ac_unit,
    [
      _Option('Very tight and flaky', 'Dry'),
      _Option('Slightly dry on the cheeks only', 'Combination'),
      _Option('Mostly unaffected', 'Normal'),
      _Option('Red, stinging or irritated', 'Sensitive'),
      _Option('Still oily', 'Oily'),
    ],
  ),
  _Question(
    'By evening, how does your bare skin look?',
    'After a full day without makeup.',
    Icons.nights_stay_outlined,
    [
      _Option('Shiny all over', 'Oily'),
      _Option('Shiny T-zone, dry cheeks', 'Combination'),
      _Option('Fresh and even', 'Normal'),
      _Option('Dull and flaky', 'Dry'),
      _Option('Blotchy or red', 'Sensitive'),
    ],
  ),
  _Question(
    'How does your skin react to sun exposure?',
    'Without sunscreen, for a short time.',
    Icons.light_mode_outlined,
    [
      _Option('Reddens and gets irritated quickly', 'Sensitive'),
      _Option('Gets much oilier', 'Oily'),
      _Option('Gets drier and flaky', 'Dry'),
      _Option('Tans evenly with no issues', 'Normal'),
      _Option('Varies by area of the face', 'Combination'),
    ],
  ),
];

class SkinTypeAssessmentScreen extends StatefulWidget {
  const SkinTypeAssessmentScreen({super.key});

  @override
  State<SkinTypeAssessmentScreen> createState() =>
      _SkinTypeAssessmentScreenState();
}

class _SkinTypeAssessmentScreenState extends State<SkinTypeAssessmentScreen> {
  int _index = 0;
  final List<int?> _answers = List<int?>.filled(_questions.length, null);

  bool get _isLast => _index == _questions.length - 1;

  void _next() {
    if (_answers[_index] == null) return;
    if (_isLast) {
      _finish();
    } else {
      setState(() => _index++);
    }
  }

  void _back() {
    if (_index > 0) setState(() => _index--);
  }

  void _finish() {
    final scores = <String, int>{
      'Oily': 0,
      'Dry': 0,
      'Normal': 0,
      'Combination': 0,
      'Sensitive': 0,
    };
    for (int i = 0; i < _questions.length; i++) {
      final type = _questions[i].options[_answers[i]!].type;
      scores[type] = scores[type]! + 1;
    }

    // Highest score wins; ties are resolved using kTypeOrder.
    String result = kTypeOrder.first;
    for (final type in kTypeOrder) {
      if (scores[type]! > scores[result]!) result = type;
    }

    SkinCareData.assessmentDone = true;
    SkinCareData.skinType = result;
    SkinCareData.scores = scores;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SkinTypeResultsScreen(skinType: result, scores: scores),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_index];
    final progress = (_index + 1) / _questions.length;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Skin Type Assessment'),
      body: SafeArea(
        child: Column(
          children: [
            // Progress
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 6),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Question ${_index + 1} of ${_questions.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: kDark,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: kPurple,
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
                      builder: (context, value, _) => LinearProgressIndicator(
                        value: value,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFE4DDF5),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(kPurple),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Question
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 16, 22, 16),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      child: KeyedSubtree(
                        key: ValueKey(_index),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppCard(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IconBadge(q.icon),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          q.text,
                                          style: const TextStyle(
                                            fontSize: 16.5,
                                            height: 1.4,
                                            fontWeight: FontWeight.w800,
                                            color: kDark,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          q.hint,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            color: kMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            for (int i = 0; i < q.options.length; i++)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _optionTile(i, q.options[i]),
                              ),
                            const SizedBox(height: 6),
                            const Center(
                              child: Text(
                                'This quiz gives general skincare guidance, not a medical diagnosis.',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 11.5, color: kMuted),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom bar
            Container(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 18),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: kBorder)),
              ),
              child: Row(
                children: [
                  if (_index > 0) ...[
                    SecondaryButton(
                      label: 'Back',
                      icon: Icons.arrow_back,
                      expanded: false,
                      onPressed: _back,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: GradientButton(
                      label: _isLast ? 'See My Results' : 'Next',
                      icon: _isLast ? Icons.check : Icons.arrow_forward,
                      onPressed: _answers[_index] == null ? null : _next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionTile(int i, _Option option) {
    final selected = _answers[_index] == i;
    return GestureDetector(
      onTap: () => setState(() => _answers[_index] = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: selected ? kTint : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? kPurple : kBorder,
            width: selected ? 1.8 : 1.2,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 22,
              width: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? kPurple : Colors.transparent,
                border: Border.all(
                  color: selected ? kPurple : const Color(0xFFC9BDE8),
                  width: 1.8,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.35,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: kDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

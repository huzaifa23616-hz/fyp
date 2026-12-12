import 'package:flutter/material.dart';

import 'skin_care_common.dart';
import 'skin_type_assessment.dart';
import 'skincare_routine.dart';
import 'skincare_recommendations.dart';

class SkinTypeResultsScreen extends StatelessWidget {
  final String skinType;
  final Map<String, int> scores;

  const SkinTypeResultsScreen({
    super.key,
    required this.skinType,
    required this.scores,
  });

  @override
  Widget build(BuildContext context) {
    final info = kSkinTypes[skinType] ?? kSkinTypes['Normal']!;
    final total = scores.values.fold<int>(0, (a, b) => a + b);
    final entries = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      backgroundColor: kBackground,
      appBar: skinCareAppBar(context, 'Your Results'),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
              children: [
                // Hero
                FadeSlideIn(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [kPurple, kLightPurple],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x4D5636B5),
                          blurRadius: 28,
                          offset: Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Icon(info.icon, color: Colors.white, size: 42),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'YOUR SKIN TYPE',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            letterSpacing: 1.4,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${info.name} Skin',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          info.tagline,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // About
                FadeSlideIn(
                  order: 1,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'About your skin type',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: kDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          info.description,
                          style: const TextStyle(
                            fontSize: 13,
                            height: 1.6,
                            color: kMuted,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: info.traits.map((t) => PillChip(t)).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Breakdown
                FadeSlideIn(
                  order: 2,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Score breakdown',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: kDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Based on your answers to the assessment',
                          style: TextStyle(fontSize: 12, color: kMuted),
                        ),
                        const SizedBox(height: 16),
                        for (final e in entries) _scoreBar(e.key, e.value, total),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Do & Don't
                FadeSlideIn(
                  order: 3,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.thumb_up_alt_outlined,
                                color: Color(0xFF2E9B6A), size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Do',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: kDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (final d in info.dos)
                          BulletLine(d, color: const Color(0xFF2E9B6A)),
                        const SizedBox(height: 8),
                        Row(
                          children: const [
                            Icon(Icons.thumb_down_alt_outlined,
                                color: Color(0xFFD9534F), size: 20),
                            SizedBox(width: 8),
                            Text(
                              "Don't",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: kDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (final d in info.donts)
                          BulletLine(
                            d,
                            icon: Icons.cancel,
                            color: const Color(0xFFD9534F),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Actions
                FadeSlideIn(
                  order: 4,
                  child: Column(
                    children: [
                      GradientButton(
                        label: 'View My Skincare Routine',
                        icon: Icons.arrow_forward,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SkincareRoutineScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SecondaryButton(
                        label: 'See Product Recommendations',
                        icon: Icons.star_outline,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SkincareRecommendationsScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SecondaryButton(
                        label: 'Retake Assessment',
                        icon: Icons.refresh,
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SkinTypeAssessmentScreen(),
                          ),
                        ),
                      ),
                    ],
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

  Widget _scoreBar(String type, int value, int total) {
    final percent = total == 0 ? 0.0 : value / total;
    final isTop = type == skinType;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                type,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: isTop ? FontWeight.w800 : FontWeight.w600,
                  color: isTop ? kPurple : kDark,
                ),
              ),
              const Spacer(),
              Text(
                '${(percent * 100).round()}%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isTop ? kPurple : kMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: percent),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => LinearProgressIndicator(
                value: v,
                minHeight: 9,
                backgroundColor: const Color(0xFFEFEAFB),
                valueColor: AlwaysStoppedAnimation<Color>(
                  isTop ? kPurple : const Color(0xFFB9A7F0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

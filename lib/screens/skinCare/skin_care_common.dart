import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────
//  SHARED DESIGN TOKENS (same palette as your existing screens)
// ─────────────────────────────────────────────────────────────
const Color kPurple = Color(0xFF5636B5);
const Color kLightPurple = Color(0xFF7B5CE0);
const Color kBackground = Color(0xFFF8F6FF);
const Color kDark = Color(0xFF302747);
const Color kMuted = Color(0xFF6E6685);
const Color kBorder = Color(0xFFE4DDF5);
const Color kTint = Color(0xFFECE6FF);
const Color kShadow = Color(0x1A5636B5);

const String kDashboardRoute = 'skin_care_dashboard';

const String kDisclaimer =
    'Skin Care guidance in this app is for general educational purposes only. '
    'It is not a medical diagnosis or a substitute for professional advice. '
    'If you have persistent, painful or worsening skin problems, please '
    'consult a qualified dermatologist.';

// ─────────────────────────────────────────────────────────────
//  SHARED (MOCK) STATE – lives in memory until backend is added
// ─────────────────────────────────────────────────────────────
class SkinCareData {
  static bool assessmentDone = false;
  static String skinType = 'Combination';
  static Map<String, int> scores = {
    'Oily': 0,
    'Dry': 0,
    'Normal': 0,
    'Combination': 0,
    'Sensitive': 0,
  };
  static List<String> selectedConcerns = ['Acne', 'Dullness'];
}

class SkinTypeInfo {
  final String name;
  final String tagline;
  final String description;
  final IconData icon;
  final List<String> traits;
  final List<String> dos;
  final List<String> donts;

  const SkinTypeInfo({
    required this.name,
    required this.tagline,
    required this.description,
    required this.icon,
    required this.traits,
    required this.dos,
    required this.donts,
  });
}

/// Order used to break ties in the assessment.
const List<String> kTypeOrder = [
  'Sensitive',
  'Combination',
  'Oily',
  'Dry',
  'Normal',
];

const Map<String, SkinTypeInfo> kSkinTypes = {
  'Oily': SkinTypeInfo(
    name: 'Oily',
    tagline: 'Naturally glowy, needs balance',
    icon: Icons.water_drop_outlined,
    description:
        'Oily skin produces more sebum than average, which can give a '
        'shiny look and make pores more visible. With the right balance '
        'of cleansing and lightweight hydration it can look fresh and healthy.',
    traits: [
      'Shine on forehead, nose and cheeks',
      'Visible pores',
      'Prone to blackheads',
      'Makeup may slide off',
    ],
    dos: [
      'Use a gentle gel or foaming cleanser',
      'Choose oil-free, non-comedogenic moisturizer',
      'Apply a lightweight sunscreen daily',
      'Look for niacinamide or salicylic acid',
    ],
    donts: [
      'Over-wash or scrub harshly',
      'Skip moisturizer completely',
      'Use heavy, oil-rich creams',
      'Pick or squeeze blemishes',
    ],
  ),
  'Dry': SkinTypeInfo(
    name: 'Dry',
    tagline: 'Needs extra moisture and protection',
    icon: Icons.opacity,
    description:
        'Dry skin produces less natural oil, so it can feel tight, rough or '
        'flaky, especially after cleansing or in cold weather. Rich '
        'moisturizers and a protective barrier routine help a lot.',
    traits: [
      'Feels tight after washing',
      'Rough or flaky patches',
      'Dull appearance',
      'Barely visible pores',
    ],
    dos: [
      'Use a creamy, non-foaming cleanser',
      'Layer hydrating serum under a rich moisturizer',
      'Look for ceramides and hyaluronic acid',
      'Apply sunscreen every morning',
    ],
    donts: [
      'Use very hot water on your face',
      'Over-exfoliate',
      'Use harsh, alcohol-heavy toners',
      'Skip moisturizer after cleansing',
    ],
  ),
  'Normal': SkinTypeInfo(
    name: 'Normal',
    tagline: 'Well balanced and low-maintenance',
    icon: Icons.face_retouching_natural,
    description:
        'Normal skin is generally balanced: not too oily and not too dry, '
        'with few sensitivities. The goal is to maintain this balance with '
        'a simple routine and consistent sun protection.',
    traits: [
      'Comfortable, even texture',
      'Small, barely visible pores',
      'Few breakouts',
      'Rarely reacts to products',
    ],
    dos: [
      'Keep a simple cleanse, moisturize, protect routine',
      'Use sunscreen daily',
      'Add antioxidants such as vitamin C',
      'Introduce new products one at a time',
    ],
    donts: [
      'Overcomplicate your routine',
      'Skip sunscreen because skin feels fine',
      'Use too many actives together',
      'Sleep in makeup',
    ],
  ),
  'Combination': SkinTypeInfo(
    name: 'Combination',
    tagline: 'Different needs in different zones',
    icon: Icons.contrast,
    description:
        'Combination skin is usually oilier in the T-zone (forehead, nose, '
        'chin) and normal or dry on the cheeks. Lightweight, balanced '
        'products work well, with extra care for drier areas.',
    traits: [
      'Oily T-zone',
      'Normal or dry cheeks',
      'Enlarged pores around the nose',
      'Occasional breakouts in the T-zone',
    ],
    dos: [
      'Use a gentle, balanced cleanser',
      'Choose a light gel-cream moisturizer',
      'Treat zones differently if needed',
      'Look for niacinamide and hyaluronic acid',
    ],
    donts: [
      'Use harsh products on dry areas',
      'Use heavy creams on the T-zone',
      'Over-cleanse the oily areas',
      'Skip hydration',
    ],
  ),
  'Sensitive': SkinTypeInfo(
    name: 'Sensitive',
    tagline: 'Gentle care for a reactive barrier',
    icon: Icons.spa_outlined,
    description:
        'Sensitive skin reacts easily to products, weather or stress, '
        'showing redness, stinging or itching. A short routine with '
        'fragrance-free, soothing products is usually best.',
    traits: [
      'Redness or flushing',
      'Stinging or burning with products',
      'Easily irritated',
      'Reactive to weather changes',
    ],
    dos: [
      'Patch test every new product',
      'Choose fragrance-free, gentle formulas',
      'Look for ceramides, centella and panthenol',
      'Use mineral sunscreen',
    ],
    donts: [
      'Introduce several new products at once',
      'Use strong acids or scrubs',
      'Use fragranced or heavily scented products',
      'Use very hot water',
    ],
  ),
};

// ─────────────────────────────────────────────────────────────
//  SHARED WIDGETS
// ─────────────────────────────────────────────────────────────

/// Pops back to the Skin Care dashboard (or the first route as a fallback).
void goToDashboard(BuildContext context) {
  Navigator.of(context).popUntil(
    (route) => route.settings.name == kDashboardRoute || route.isFirst,
  );
}

PreferredSizeWidget skinCareAppBar(
  BuildContext context,
  String title, {
  bool showHome = true,
  List<Widget> actions = const [],
}) {
  return AppBar(
    backgroundColor: kPurple,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    title: Text(
      title,
      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
    ),
    flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kPurple, kLightPurple],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    ),
    actions: [
      ...actions,
      if (showHome)
        IconButton(
          tooltip: 'Skin Care Home',
          icon: const Icon(Icons.home_outlined),
          onPressed: () => goToDashboard(context),
        ),
    ],
  );
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(color: kShadow, blurRadius: 22, offset: Offset(0, 10)),
        ],
      ),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: const Color(0x1A5636B5),
          highlightColor: const Color(0x0D5636B5),
          child: Container(
            width: double.infinity,
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: kBorder),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expanded;

  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.45 : 1,
      child: Container(
        width: expanded ? double.infinity : null,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [kPurple, kLightPurple]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4D5636B5),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 8),
                    Icon(icon, color: Colors.white, size: 18),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expanded;

  const SecondaryButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: expanded ? double.infinity : null,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: kPurple, size: 18),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: const TextStyle(
                    color: kPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DisclaimerCard extends StatelessWidget {
  final String text;
  const DisclaimerCard({super.key, this.text = kDisclaimer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFE0A3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 19, color: Color(0xFFB7791F)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
                color: Color(0xFF8A5B12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionTitle(this.title, {super.key, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: kDark,
            ),
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionLabel!,
              style: const TextStyle(
                color: kPurple,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
      ],
    );
  }
}

class IconBadge extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color background;
  final Color color;

  const IconBadge(
    this.icon, {
    super.key,
    this.size = 46,
    this.background = kTint,
    this.color = kPurple,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, background],
        ),
        borderRadius: BorderRadius.circular(size * 0.32),
        border: Border.all(color: background, width: 1.5),
      ),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}

class PillChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;

  const PillChip(
    this.label, {
    super.key,
    this.background = const Color(0xFFF1ECFF),
    this.foreground = kPurple,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }
}

class FadeSlideIn extends StatelessWidget {
  final int order;
  final Widget child;

  const FadeSlideIn({super.key, this.order = 0, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 450 + order * 90),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 22 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

class BulletLine extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;

  const BulletLine(
    this.text, {
    super.key,
    this.icon = Icons.check_circle,
    this.color = kPurple,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, height: 1.45, color: kMuted),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'skin_disease_model.dart';

// ─────────────────────────────────────────────
// THEME
// ─────────────────────────────────────────────
class DDColors {
  DDColors._();

  static const Color primary = Color(0xFF7C4DFF);
  static const Color primaryDark = Color(0xFF5E35B1);
  static const Color primaryLight = Color(0xFFEDE7F6);
  static const Color background = Color(0xFFF7F5FC);
  static const Color textDark = Color(0xFF2D2347);
  static const Color textMuted = Color(0xFF7A7391);
  static const Color success = Color(0xFF2E9E6B);
  static const Color warning = Color(0xFFF5A623);
  static const Color danger = Color(0xFFE5484D);

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFF9B6BFF), Color(0xFF5E35B1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// ─────────────────────────────────────────────
// NAVIGATION HELPERS
// ─────────────────────────────────────────────
const String _ddPrefix = 'dd/';

Route<T> ddRoute<T>(Widget page, String name) {
  return MaterialPageRoute<T>(
    builder: (_) => page,
    settings: RouteSettings(name: '$_ddPrefix$name'),
  );
}

bool ddIsModuleRoute(Route<dynamic> route) =>
    (route.settings.name ?? '').startsWith(_ddPrefix);

void ddPopToDashboard(BuildContext context) {
  Navigator.of(context).popUntil((r) => !ddIsModuleRoute(r));
}

void ddSnack(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: error ? DDColors.danger : DDColors.primaryDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
}

// ─────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────
class Prediction {
  final String name;
  final double confidence;

  const Prediction(this.name, this.confidence);
}

class DiseaseInfo {
  final String id;
  final String name;
  final String category;
  final String overview;
  final IconData icon;
  final List<String> symptoms;
  final List<String> causes;
  final List<String> careTips;
  final List<String> avoid;
  final List<String> seeDoctorIf;

  const DiseaseInfo({
    required this.id,
    required this.name,
    required this.category,
    required this.overview,
    required this.icon,
    required this.symptoms,
    required this.causes,
    required this.careTips,
    required this.avoid,
    required this.seeDoctorIf,
  });
}

class ScanRecord {
  final String id;
  final DateTime date;

  // Stores the Hive image ID, not a device file path.
  final String? imagePath;

  final String bodyArea;
  final DiseaseInfo condition;
  final double confidence;
  final List<Prediction> alternatives;
  final String modelVersion;

  const ScanRecord({
    required this.id,
    required this.date,
    required this.imagePath,
    required this.bodyArea,
    required this.condition,
    required this.confidence,
    required this.alternatives,
    required this.modelVersion,
  });
}

// ─────────────────────────────────────────────
// CONDITION CATALOG
// ─────────────────────────────────────────────
class DetectionData {
  DetectionData._();

  static const List<String> bodyAreas = [
    'Face',
    'Neck',
    'Scalp',
    'Chest',
    'Back',
    'Arm',
    'Hand',
    'Abdomen',
    'Leg',
    'Foot',
  ];

  static const List<DiseaseInfo> diseases = [
    DiseaseInfo(
      id: 'acne',
      name: 'Acne Vulgaris',
      category: 'Inflammatory skin condition',
      icon: Icons.blur_on_rounded,
      overview:
          'A common condition where hair follicles become clogged with oil and dead skin cells. It often causes pimples, blackheads or whiteheads, mostly on the face, chest and back.',
      symptoms: [
        'Whiteheads and blackheads',
        'Red, tender pimples',
        'Deeper painful lumps or cysts',
        'Dark or red marks after healing',
      ],
      causes: [
        'Excess oil (sebum) production',
        'Clogged pores',
        'Hormonal changes',
        'Friction or some cosmetic products',
      ],
      careTips: [
        'Wash the area gently twice a day with a mild cleanser',
        'Use a non-comedogenic moisturizer and daily sunscreen',
        'Keep hands and phone screens away from your face',
        'Change pillowcases and towels regularly',
      ],
      avoid: [
        'Picking or squeezing spots',
        'Harsh scrubbing or over-washing',
        'Heavy, oily skin or hair products',
      ],
      seeDoctorIf: [
        'Deep, painful cysts or scarring appear',
        'No improvement after several weeks of gentle care',
        'It is affecting your confidence or mood',
      ],
    ),
    DiseaseInfo(
      id: 'eczema',
      name: 'Eczema (Atopic Dermatitis)',
      category: 'Chronic inflammatory condition',
      icon: Icons.healing_rounded,
      overview:
          'A long-term condition that makes skin dry, itchy and inflamed. It tends to flare up and settle down, and often begins in childhood.',
      symptoms: [
        'Dry, very itchy skin',
        'Red or brownish-grey patches',
        'Small raised bumps that may ooze',
        'Thickened or cracked skin',
      ],
      causes: [
        'A weakened skin barrier and immune response',
        'Family history of allergies or asthma',
        'Irritants such as harsh soaps or fabrics',
        'Stress, dry weather or sweating',
      ],
      careTips: [
        'Moisturize often, especially right after bathing',
        'Take short lukewarm showers instead of hot ones',
        'Wear soft, breathable cotton clothing',
        'Keep a note of what seems to trigger flare-ups',
      ],
      avoid: [
        'Very hot water',
        'Fragranced soaps and detergents',
        'Scratching the affected skin',
      ],
      seeDoctorIf: [
        'Signs of infection such as pus, crusting or fever',
        'Itching is disturbing your sleep',
        'The rash is spreading or getting worse',
      ],
    ),
    DiseaseInfo(
      id: 'psoriasis',
      name: 'Psoriasis',
      category: 'Chronic autoimmune condition',
      icon: Icons.layers_rounded,
      overview:
          'A long-term condition where skin cells build up faster than normal, forming thick, scaly patches. It can come and go over time.',
      symptoms: [
        'Thick red patches with silvery scales',
        'Dry, cracked skin that may bleed',
        'Itching or burning',
        'Thickened or pitted nails',
      ],
      causes: [
        'Overactive immune system',
        'Genetic factors',
        'Triggers such as stress, infections or skin injury',
        'Cold, dry weather',
      ],
      careTips: [
        'Moisturize regularly to reduce dryness and scaling',
        'Use gentle, fragrance-free skin products',
        'Find healthy ways to manage stress',
        'Keep a diary of flare-ups and possible triggers',
      ],
      avoid: [
        'Scratching or picking at scales',
        'Skin injuries such as cuts and scrapes',
        'Smoking and heavy alcohol use',
      ],
      seeDoctorIf: [
        'Joint pain or swelling develops',
        'Patches cover large areas of the body',
        'Skin becomes painful, cracked or infected',
      ],
    ),
    DiseaseInfo(
      id: 'fungal',
      name: 'Fungal Skin Infection (Ringworm)',
      category: 'Infectious skin condition',
      icon: Icons.bubble_chart_rounded,
      overview:
          'A common skin infection caused by fungi, not worms. It often appears as a ring-shaped, itchy, scaly patch and can spread through contact.',
      symptoms: [
        'Ring-shaped red, scaly patch',
        'Itching',
        'Raised edges with a clearer centre',
        'Patches that slowly spread',
      ],
      causes: [
        'Contact with infected people, animals or surfaces',
        'Warm, moist environments',
        'Sharing towels, clothing or sports gear',
      ],
      careTips: [
        'Keep the area clean and dry',
        'Wash towels and bedding separately in hot water',
        'Wear loose, breathable clothing',
        'Wash your hands after touching the area',
      ],
      avoid: [
        'Sharing towels or clothing',
        'Scratching, which can spread it',
        'Staying in damp or sweaty clothes',
      ],
      seeDoctorIf: [
        'The patch is spreading or not improving',
        'It affects the scalp or nails',
        'You have a weakened immune system',
      ],
    ),
    DiseaseInfo(
      id: 'rosacea',
      name: 'Rosacea',
      category: 'Chronic facial redness condition',
      icon: Icons.face_retouching_natural_rounded,
      overview:
          'A long-term condition that causes redness and visible blood vessels on the face, sometimes with small bumps. Symptoms often flare and fade.',
      symptoms: [
        'Persistent redness on the cheeks, nose or forehead',
        'Visible small blood vessels',
        'Acne-like bumps',
        'Burning or stinging sensation',
      ],
      causes: [
        'Blood vessel and immune system factors',
        'Triggers like sun, heat, spicy food, alcohol or stress',
        'Family history',
      ],
      careTips: [
        'Use broad-spectrum sunscreen every day',
        'Choose gentle, fragrance-free skincare',
        'Track and avoid your personal triggers',
        'Protect your face from wind and cold',
      ],
      avoid: [
        'Known flare-up triggers',
        'Alcohol-based or harsh products',
        'Hot water on the face',
      ],
      seeDoctorIf: [
        'Your eyes feel irritated, dry or painful',
        'Skin on the nose looks thickened',
        'Redness is getting worse over time',
      ],
    ),
    DiseaseInfo(
      id: 'nevus',
      name: 'Mole (Nevus)',
      category: 'Pigmented skin lesion',
      icon: Icons.circle_outlined,
      overview:
          'Moles are common clusters of pigment cells. Most are harmless, but any change in size, shape or colour should be checked by a professional.',
      symptoms: [
        'Round or oval flat or slightly raised spot',
        'Even brown, tan or pink colour',
        'Smooth, well-defined border',
      ],
      causes: [
        'Clusters of pigment-producing cells',
        'Genetics',
        'Sun exposure may increase the number of moles',
      ],
      careTips: [
        'Check your skin regularly and photograph moles to track changes',
        'Use sun protection every day',
        'Learn the ABCDE warning signs (Asymmetry, Border, Colour, Diameter, Evolving)',
        'Book routine skin checks',
      ],
      avoid: [
        'Picking or scratching moles',
        'Sunbeds and tanning',
        'Ignoring any changes',
      ],
      seeDoctorIf: [
        'A mole changes in size, shape or colour',
        'It bleeds, itches or becomes crusted',
        'It looks asymmetrical or has several colours',
      ],
    ),
  ];
}

// ─────────────────────────────────────────────
// SERVICE LAYER
// ─────────────────────────────────────────────
abstract class DetectionService extends ChangeNotifier {
  static DetectionService instance = ModelDetectionService();

  Future<ScanRecord> analyzeImage({
    required String? imagePath,
    required String bodyArea,
  });

  Future<List<ScanRecord>> getHistory();

  Future<void> saveScan(ScanRecord record);

  Future<void> deleteScan(String id);

  Future<void> clearHistory();
}

class ModelDetectionService extends DetectionService {
  final SkinDiseaseModel _model = SkinDiseaseModel();
  final List<ScanRecord> _history = [];

  @override
  Future<ScanRecord> analyzeImage({
    required String? imagePath,
    required String bodyArea,
  }) async {
    final photos = Hive.box<Uint8List>('skin_images');
    final photo = imagePath == null ? null : photos.get(imagePath);
    if (photo == null) {
      throw const ScanAnalysisException('Select a photo to analyze.');
    }

    final scores = await _model.predict(photo);
    const classIds = ['acne', 'psoriasis', 'nevus'];
    final ranked = List.generate(classIds.length, (index) => index)
      ..sort((a, b) => scores[b].compareTo(scores[a]));
    final conditions = [
      for (final id in classIds)
        DetectionData.diseases.firstWhere((condition) => condition.id == id),
    ];
    final date = DateTime.now();

    return ScanRecord(
      id: 'SN-${date.microsecondsSinceEpoch}',
      date: date,
      imagePath: imagePath,
      bodyArea: bodyArea,
      condition: conditions[ranked.first],
      confidence: scores[ranked.first],
      alternatives: [
        for (final index in ranked.skip(1))
          Prediction(conditions[index].name, scores[index]),
      ],
      modelVersion: 'Skin Nova MobileNetV2 (3-class)',
    );
  }

  @override
  Future<List<ScanRecord>> getHistory() async {
    final list = List<ScanRecord>.from(_history)
      ..sort((a, b) => b.date.compareTo(a.date));

    return list;
  }

  @override
  Future<void> saveScan(ScanRecord record) async {
    _history.insert(0, record);
    notifyListeners();
  }

  @override
  Future<void> deleteScan(String id) async {
    final photos = Hive.box<Uint8List>('skin_images');
    await photos.deleteAll(
      _history
          .where((scan) => scan.id == id)
          .map((scan) => scan.imagePath)
          .whereType<String>(),
    );
    _history.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  @override
  Future<void> clearHistory() async {
    final photos = Hive.box<Uint8List>('skin_images');
    await photos.deleteAll(
      _history.map((scan) => scan.imagePath).whereType<String>(),
    );
    _history.clear();
    notifyListeners();
  }
}

// ─────────────────────────────────────────────
// FORMAT HELPERS
// ─────────────────────────────────────────────
const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

String formatTime(DateTime d) {
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute.toString().padLeft(2, '0');

  return '$h:$m ${d.hour >= 12 ? 'PM' : 'AM'}';
}

String percent(double v) => '${(v * 100).round()}%';

Color confidenceColor(double v) {
  if (v >= 0.8) return DDColors.success;
  if (v >= 0.65) return DDColors.primary;
  return DDColors.warning;
}

String confidenceLabel(double v) {
  if (v >= 0.8) return 'High confidence';
  if (v >= 0.65) return 'Moderate confidence';
  return 'Low confidence';
}

// ─────────────────────────────────────────────
// REUSABLE WIDGETS
// ─────────────────────────────────────────────
PreferredSizeWidget ddAppBar(
  String title, {
  List<Widget>? actions,
  Widget? leading,
  bool automaticallyImplyLeading = true,
}) {
  return AppBar(
    title: Text(
      title,
      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
    ),
    centerTitle: true,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: Colors.white,
    backgroundColor: DDColors.primary,
    flexibleSpace: Container(
      decoration: const BoxDecoration(gradient: DDColors.gradient),
    ),
    leading: leading,
    automaticallyImplyLeading: automaticallyImplyLeading,
    actions: actions,
  );
}

class DDCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color color;

  const DDCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: DDColors.primary.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class DDPrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool loading;

  const DDPrimaryButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: DDColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: DDColors.primary.withOpacity(0.35),
          disabledForegroundColor: Colors.white70,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class DDOutlineButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Color color;

  const DDOutlineButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.color = DDColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withOpacity(0.6), width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class DDBottomBar extends StatelessWidget {
  final Widget child;

  const DDBottomBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(top: false, child: child),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  final Widget? trailing;

  const SectionTitle(this.text, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: DDColors.textDark,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class DisclaimerBanner extends StatelessWidget {
  final String text;

  const DisclaimerBanner({
    super.key,
    this.text =
        'This is an AI-generated estimate for informational purposes only. It is not a medical diagnosis. Please consult a qualified healthcare professional.',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: DDColors.warning.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: DDColors.warning.withOpacity(0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: DDColors.warning,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.4,
                color: DDColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BulletList extends StatelessWidget {
  final List<String> items;
  final IconData icon;
  final Color color;

  const BulletList({
    super.key,
    required this.items,
    this.icon = Icons.check_circle_rounded,
    this.color = DDColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Icon(icon, size: 18, color: color),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      t,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: DDColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

// ─────────────────────────────────────────────
// HIVE IMAGE THUMBNAIL
// imagePath now contains a Hive key, not a file path.
// ─────────────────────────────────────────────
class ScanThumb extends StatelessWidget {
  final String? imagePath;
  final double? width;
  final double height;
  final double radius;

  const ScanThumb({
    super.key,
    this.imagePath,
    this.width,
    required this.height,
    this.radius = 14,
  });

  Widget _placeholder() {
    return Container(
      decoration: const BoxDecoration(gradient: DDColors.gradient),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: Colors.white70,
          size: height > 100 ? 56 : 26,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: SizedBox(width: width, height: height, child: _placeholder()),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: FutureBuilder<Box<Uint8List>>(
          future: Hive.openBox<Uint8List>('skin_images'),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done ||
                !snapshot.hasData) {
              return _placeholder();
            }

            final bytes = snapshot.data!.get(imagePath);

            if (bytes == null) {
              return _placeholder();
            }

            return Image.memory(
              bytes,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _placeholder(),
            );
          },
        ),
      ),
    );
  }
}

class ConfidenceChip extends StatelessWidget {
  final double value;

  const ConfidenceChip(this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = confidenceColor(value);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        percent(value),
        style: TextStyle(color: c, fontWeight: FontWeight.w700, fontSize: 13),
      ),
    );
  }
}

class ConfidenceRing extends StatelessWidget {
  final double value;
  final double size;

  const ConfidenceRing({super.key, required this.value, this.size = 96});

  @override
  Widget build(BuildContext context) {
    final c = confidenceColor(value);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 9,
              strokeCap: StrokeCap.round,
              backgroundColor: DDColors.primaryLight,
              valueColor: AlwaysStoppedAnimation<Color>(c),
            ),
          ),
          Text(
            percent(value),
            style: TextStyle(
              fontSize: size * 0.24,
              fontWeight: FontWeight.w800,
              color: c,
            ),
          ),
        ],
      ),
    );
  }
}

class ScanTile extends StatelessWidget {
  final ScanRecord record;
  final VoidCallback onTap;

  const ScanTile({super.key, required this.record, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return DDCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ScanThumb(imagePath: record.imagePath, width: 60, height: 60),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.condition.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: DDColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${record.bodyArea} • ${formatDate(record.date)}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: DDColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ConfidenceChip(record.confidence),
              const SizedBox(height: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: DDColors.textMuted,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DDEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const DDEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(
              color: DDColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 42, color: DDColors.primary),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: DDColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
              color: DDColors.textMuted,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 20),
            SizedBox(
              width: 220,
              child: DDPrimaryButton(label: actionLabel!, onPressed: onAction),
            ),
          ],
        ],
      ),
    );
  }
}

class DDErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const DDErrorState({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return DDCard(
      child: Column(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: DDColors.danger,
            size: 40,
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: DDColors.textDark, height: 1.4),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 160,
            child: DDOutlineButton(
              label: 'Try again',
              icon: Icons.refresh_rounded,
              onPressed: onRetry,
            ),
          ),
        ],
      ),
    );
  }
}

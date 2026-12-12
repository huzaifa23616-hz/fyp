import 'package:flutter/material.dart';

// Colours (same Skin Nova AI palette). Private to this file on purpose so it
// never clashes with constants in your other screens.
const Color _primary = Color(0xFF5636B5);
const Color _lightPurple = Color(0xFF7B5CE0);
const Color _background = Color(0xFFF8F6FF);
const Color _darkText = Color(0xFF302747);
const Color _mutedText = Color(0xFF6E6685);
const Color _border = Color(0xFFE4DDF5);
const Color _tint = Color(0xFFF1ECFF);
const Color _warning = Color(0xFFD9822B);

/// Medical disclaimer + image consent, shown before a skin image is uploaded.
///
/// Use [MedicalDisclaimerScreen.open] instead of pushing the upload screen
/// directly. The user must tick the consent box to continue. Once accepted,
/// it is not shown again until the app is restarted.
class MedicalDisclaimerScreen extends StatefulWidget {
  /// The screen to open after the user accepts (your image upload screen).
  final Widget nextScreen;

  /// Optional: builds the route used for page transitions (for example your
  /// existing `ddRoute`). Defaults to a normal MaterialPageRoute.
  final Route<dynamic> Function(Widget screen)? routeBuilder;

  const MedicalDisclaimerScreen({
    super.key,
    required this.nextScreen,
    this.routeBuilder,
  });

  static bool _acceptedThisSession = false;

  /// Opens the disclaimer, or goes straight to [nextScreen] if the user has
  /// already accepted during this app session.
  static void open(
    BuildContext context, {
    required Widget nextScreen,
    Route<dynamic> Function(Widget screen)? routeBuilder,
  }) {
    final Widget target = _acceptedThisSession
        ? nextScreen
        : MedicalDisclaimerScreen(
            nextScreen: nextScreen,
            routeBuilder: routeBuilder,
          );
    final Route<dynamic> route = routeBuilder != null
        ? routeBuilder(target)
        : MaterialPageRoute<void>(builder: (_) => target);
    Navigator.of(context).push(route);
  }

  @override
  State<MedicalDisclaimerScreen> createState() =>
      _MedicalDisclaimerScreenState();
}

class _MedicalDisclaimerScreenState extends State<MedicalDisclaimerScreen> {
  bool _agreed = false;

  void _continue() {
    MedicalDisclaimerScreen._acceptedThisSession = true;
    // Replace this screen so Back from the upload screen returns to the scan
    // guidelines instead of showing the disclaimer again.
    final builder = widget.routeBuilder;
    final Route<dynamic> route = builder != null
        ? builder(widget.nextScreen)
        : MaterialPageRoute<void>(builder: (_) => widget.nextScreen);
    Navigator.of(context).pushReplacement(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Before You Continue',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [_primary, _lightPurple],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        children: [
          Center(
            child: Container(
              height: 76,
              width: 76,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFF1EBFF), Color(0xFFDCD0FF)],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x405636B5),
                    blurRadius: 22,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.gpp_maybe_outlined,
                color: _primary,
                size: 40,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Important Information',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _darkText,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Please read the points below before uploading a skin image.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, height: 1.5, color: _mutedText),
          ),
          const SizedBox(height: 22),
          const _InfoCard(
            icon: Icons.medical_information_outlined,
            title: 'Not a medical diagnosis',
            text:
                'Skin Nova AI gives AI-assisted information about '
                'supported skin conditions. Results can be wrong and do not '
                'replace a diagnosis from a qualified dermatologist.',
          ),
          const _InfoCard(
            icon: Icons.photo_camera_outlined,
            title: 'Your image',
            text:
                'Your photo is stored locally and processed on your device. '
                'Avoid including identifying details, such as ID cards, '
                'in your photo.',
          ),
          const _InfoCard(
            icon: Icons.tips_and_updates_outlined,
            title: 'Better results',
            text:
                'Use clear, well-lit and focused photos of the affected '
                'area. Blurry or dark images may give unreliable results.',
          ),
          const _InfoCard(
            icon: Icons.warning_amber_rounded,
            title: 'When to see a doctor urgently',
            text:
                'Seek medical help right away for a mole or spot that is '
                'changing, bleeding or painful, a rash that spreads quickly, '
                'or a skin problem with fever. Do not wait for the app.',
            accent: _warning,
          ),
          const SizedBox(height: 4),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _agreed ? _primary : _border),
            ),
            child: CheckboxListTile(
              value: _agreed,
              onChanged: (v) => setState(() => _agreed = v ?? false),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: _primary,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: const Text(
                'I understand that this app does not give a medical '
                'diagnosis, and I agree to upload my skin image for '
                'analysis.',
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: _darkText,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: _border)),
          ),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _primary,
                      side: const BorderSide(color: _primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Go Back',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _agreed ? _continue : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color(0xFFD9D2EE),
                      disabledForegroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'I Agree & Continue',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final Color accent;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.text,
    this.accent = _primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x145636B5),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: accent == _primary ? _tint : const Color(0xFFFFF1E0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: _darkText,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: _mutedText,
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

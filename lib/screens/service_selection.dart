import 'package:flutter/material.dart';
import 'skin_care_dashboard.dart';
import 'disease_detection_dashboard.dart';
import 'SkinDisease/dermatologist_locator.dart';
import 'settings_screen.dart';

const Color primaryPurple = Color(0xFF5636B5);
const Color pageBackground = Color(0xFFF8F6FF);

// Extra design tokens (visual only)
const Color _lightPurple = Color(0xFF7B5CE0);
const Color _darkText = Color(0xFF302747);
const Color _mutedText = Color(0xFF6E6685);
const Color _softShadow = Color(0x1A5636B5); // purple @ ~10%
const Color _softBorder = Color(0xFFE4DDF5);

class ServiceSelectionScreen extends StatelessWidget {
  const ServiceSelectionScreen({super.key});

  void navigate(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  // Fade + slide-up entrance for each section
  Widget _entrance({required int order, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + order * 120),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: Stack(
        children: [
          // Soft decorative background circles
          Positioned(
            top: -90,
            right: -70,
            child: Container(
              height: 240,
              width: 240,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x335636B5), Color(0x005636B5)],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -110,
            left: -80,
            child: Container(
              height: 260,
              width: 260,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x267B5CE0), Color(0x007B5CE0)],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 25,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 25),

                      _entrance(
                        order: 0,
                        child: Column(
                          children: [
                            Container(
                              height: 90,
                              width: 90,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFFF1EBFF),
                                    Color(0xFFDCD0FF),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2.5,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x405636B5),
                                    blurRadius: 28,
                                    offset: Offset(0, 12),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.health_and_safety_outlined,
                                color: primaryPurple,
                                size: 46,
                              ),
                            ),

                            const SizedBox(height: 22),

                            ShaderMask(
                              shaderCallback: (bounds) =>
                                  const LinearGradient(
                                    colors: [primaryPurple, _lightPurple],
                                  ).createShader(bounds),
                              child: const Text(
                                'Skin Nova AI',
                                style: TextStyle(
                                  fontSize: 29,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.3,
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              'Your Personal Skin Health Companion',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                letterSpacing: 0.2,
                                color: _mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      _entrance(
                        order: 1,
                        child: Column(
                          children: [
                            const Text(
                              'What would you like to explore?',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: _darkText,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Small accent bar under the heading
                            Container(
                              height: 4,
                              width: 44,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [primaryPurple, _lightPurple],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),

                            const SizedBox(height: 14),

                            const Text(
                              'Choose one of our specialized services to continue.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.5,
                                color: _mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      _entrance(
                        order: 2,
                        child: ServiceCard(
                          icon: Icons.spa_outlined,
                          title: 'Skin Care',
                          subtitle: 'Personalized Skincare Guidance',
                          description:
                          'Explore skincare routines, understand your skin '
                              'type, get skincare recommendations and monitor '
                              'your skin health progress.',
                          iconBackground: const Color(0xFFECE6FF),
                          onTap: () {
                            navigate(
                              context,
                              const  SkinCareDashboardScreen(),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 22),

                      _entrance(
                        order: 3,
                        child: ServiceCard(
                          icon: Icons.biotech_outlined,
                          title: 'Skin Disease Detection',
                          subtitle: 'AI-Assisted Skin Analysis',
                          description:
                          'Upload a skin image for AI-assisted analysis '
                              'of supported skin conditions and view possible '
                              'findings.',
                          iconBackground: const Color(0xFFE6EFFF),
                          onTap: () {
                            navigate(
                              context,
                              const DiseaseDetectionDashboard(),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 22),

                      _entrance(
                        order: 4,
                        child: ServiceCard(
                          icon: Icons.medical_services_outlined,
                          title: 'Consult a Dermatologist',
                          subtitle: 'Find Dermatologists & Book Appointments',
                          description:
                          'Search dermatologists by city or area, view '
                              'their profiles and clinic details, and book '
                              'an appointment slot.',
                          iconBackground: const Color(0xFFEAE3FF),
                          onTap: () {
                            navigate(
                              context,
                              const DermatologistLocator(),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 30),

                      _entrance(
                        order: 5,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.touch_app_outlined,
                              size: 15,
                              color: Color(0xFF8A829C),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Select a service to get started.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF8A829C),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Profile & settings shortcut (top-right)
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(
                    side: BorderSide(color: _softBorder),
                  ),
                  elevation: 2,
                  shadowColor: _softShadow,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => navigate(context, const SettingsScreen()),
                    child: const Padding(
                      padding: EdgeInsets.all(10),
                      child: Icon(
                        Icons.settings_outlined,
                        color: primaryPurple,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final Color iconBackground;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.iconBackground,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: _softShadow,
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: const Color(0x1A5636B5),
          highlightColor: const Color(0x0D5636B5),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _softBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 62,
                      width: 62,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.white, iconBackground],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: iconBackground, width: 1.5),
                      ),
                      child: Icon(
                        icon,
                        color: primaryPurple,
                        size: 32,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 34,
                      width: 34,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: pageBackground,
                      ),
                      child: const Icon(
                        Icons.north_east_rounded,
                        size: 17,
                        color: primaryPurple,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: _darkText,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1ECFF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: primaryPurple,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.6,
                    color: _mutedText,
                  ),
                ),

                const SizedBox(height: 18),

                const Divider(height: 1, color: Color(0xFFEFEAFB)),

                const SizedBox(height: 14),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [primaryPurple, _lightPurple],
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x4D5636B5),
                            blurRadius: 12,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Explore Module',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 17,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ModulePlaceholder extends StatelessWidget {
  final String title;

  const ModulePlaceholder({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryPurple, _lightPurple],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 28),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _softBorder),
            boxShadow: const [
              BoxShadow(
                color: _softShadow,
                blurRadius: 30,
                offset: Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFECE6FF),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.construction_outlined,
                  color: primaryPurple,
                  size: 34,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '$title Module',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: primaryPurple,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
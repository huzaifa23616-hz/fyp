import 'package:flutter/material.dart';

import 'edit_profile.dart';

// Skin Nova AI palette (private to this file, so it cannot clash with
// constants declared in your other screens).
const Color _primary = Color(0xFF5636B5);
const Color _lightPurple = Color(0xFF7B5CE0);
const Color _background = Color(0xFFF8F6FF);
const Color _darkText = Color(0xFF302747);
const Color _mutedText = Color(0xFF6E6685);
const Color _border = Color(0xFFE4DDF5);
const Color _tint = Color(0xFFF1ECFF);
const Color _danger = Color(0xFFD64545);

/// Profile & Settings screen (frontend-only demo).
///
/// Logout returns to the app's first route (your Welcome screen).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _routineReminders = true;

  void _showInfo(String title, String body) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: _darkText,
            fontSize: 18,
          ),
        ),
        content: SingleChildScrollView(
          child: Text(
            body,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: _mutedText,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close', style: TextStyle(color: _primary)),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Log out?',
          style: TextStyle(fontWeight: FontWeight.w800, color: _darkText),
        ),
        content: const Text(
          'You will return to the welcome screen.',
          style: TextStyle(color: _mutedText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel', style: TextStyle(color: _mutedText)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              'Log Out',
              style: TextStyle(color: _danger, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      // The first route of the app is the Welcome screen.
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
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
          'Profile & Settings',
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
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          // Profile header (updates live when the profile is edited)
          ValueListenableBuilder<UserProfile>(
            valueListenable: UserProfileStore.profile,
            builder: (context, profile, _) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [_primary, _lightPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D5636B5),
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Text(
                        profile.initials,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: _primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            profile.email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              const _HeaderChip('Demo account'),
                              if (profile.skinType.isNotEmpty)
                                _HeaderChip('${profile.skinType} skin'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit profile',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const EditProfileScreen(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const _SectionLabel('Preferences'),
          _SettingsCard(
            children: [
              _SwitchTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'App updates and health tips',
                value: _notifications,
                onChanged: (v) => setState(() => _notifications = v),
              ),
              _SwitchTile(
                icon: Icons.alarm_rounded,
                title: 'Skincare routine reminders',
                subtitle: 'Morning and evening reminders',
                value: _routineReminders,
                onChanged: (v) => setState(() => _routineReminders = v),
              ),
            ],
          ),

          const _SectionLabel('Help & Support'),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: const _SettingsCard(
              children: [
                _FaqTile(
                  question: 'How does the skin analysis work?',
                  answer: 'You upload a clear photo of the affected area. The '
                      'app uses an AI model to estimate which supported skin '
                      'condition it may be and shows information and care '
                      'guidance.',
                ),
                _FaqTile(
                  question: 'Is the result a diagnosis?',
                  answer: 'No. Results are AI-assisted estimates only and can '
                      'be wrong. Always confirm with a qualified '
                      'dermatologist.',
                ),
                _FaqTile(
                  question: 'How do I get the best scan result?',
                  answer: 'Use bright natural light, keep the photo in focus, '
                      'stay about 10-15 cm away, and capture one area at a '
                      'time on clean skin.',
                ),
                _FaqTile(
                  question: 'How do I book a dermatologist?',
                  answer: 'Open "Consult a Dermatologist" from the home '
                      'screen, search by city or area, view a profile and '
                      'choose a date and time. Bookings in this version are '
                      'demo only.',
                ),
              ],
            ),
          ),

          const _SectionLabel('About'),
          _SettingsCard(
            children: [
              _NavTile(
                icon: Icons.info_outline_rounded,
                title: 'About Skin Nova AI',
                onTap: () => _showInfo(
                  'About Skin Nova AI',
                  'Skin Nova AI - Intelligent Skin Health Monitoring and '
                      'Disease Detection System.\n\nIt combines skincare '
                      'guidance, AI-assisted skin disease detection and a '
                      'dermatologist locator in one app.\n\nVersion 1.0.0 '
                      '(final year project demo).',
                ),
              ),
              _NavTile(
                icon: Icons.medical_information_outlined,
                title: 'Medical Disclaimer',
                onTap: () => _showInfo(
                  'Medical Disclaimer',
                  'Skin Nova AI provides general information and AI-assisted '
                      'estimates only. It is not a medical device and does '
                      'not replace professional medical advice, diagnosis or '
                      'treatment. Always seek the advice of a qualified '
                      'dermatologist or doctor about any skin concern.',
                ),
              ),
              _NavTile(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy Notice',
                onTap: () => _showInfo(
                  'Privacy Notice',
                  'In this demo version, photos are used only to generate '
                      'your scan result. Secure storage and account data '
                      'handling will be added with the backend.',
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),
          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              onPressed: _confirmLogout,
              icon: const Icon(Icons.logout_rounded),
              label: const Text(
                'Log Out',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: _danger,
                side: const BorderSide(color: _danger),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Skin Nova AI  -  v1.0.0 (demo)',
              style: TextStyle(fontSize: 12, color: _mutedText),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final String text;

  const _HeaderChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0x33FFFFFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 0, 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: _darkText,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i != children.length - 1) {
        items.add(const Divider(height: 1, indent: 60, color: _border));
      }
    }
    return Container(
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(children: items),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final IconData icon;

  const _IconBox(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: _tint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: _primary, size: 20),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeColor: _primary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      secondary: _IconBox(icon),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: _darkText,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12.5, color: _mutedText),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: _IconBox(icon),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: _darkText,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: _mutedText,
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqTile({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      iconColor: _primary,
      collapsedIconColor: _mutedText,
      title: Text(
        question,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: _darkText,
        ),
      ),
      children: [
        Text(
          answer,
          style: const TextStyle(fontSize: 13, height: 1.5, color: _mutedText),
        ),
      ],
    );
  }
}

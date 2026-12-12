import 'package:flutter/material.dart';

import 'skinCare/ai_skincare_plan.dart';
import 'skinCare/skin_care_common.dart';

class SkinCareDashboardScreen extends StatelessWidget {
  const SkinCareDashboardScreen({super.key});

  static Route<void> route() => MaterialPageRoute<void>(
    settings: const RouteSettings(name: kDashboardRoute),
    builder: (_) => const SkinCareDashboardScreen(),
  );

  @override
  Widget build(BuildContext context) => const AiSkincarePlanScreen();
}

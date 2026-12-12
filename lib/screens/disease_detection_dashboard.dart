// lib/screens/disease_detection_dashboard.dart
//
// Main entry screen of the Skin Disease Detection module.
// Open it from your service-selection screen with:
//   Navigator.push(context,
//     MaterialPageRoute(builder: (_) => const DiseaseDetectionDashboard()));

import 'package:flutter/material.dart';

import 'SkinDisease/detection_history.dart';
import 'SkinDisease/disease_detection_common.dart';
import 'SkinDisease/disease_information.dart';
import 'SkinDisease/scan_guidelines.dart';
import 'SkinDisease/scan_report_details.dart';

class DiseaseDetectionDashboard extends StatefulWidget {
  const DiseaseDetectionDashboard({super.key});

  @override
  State<DiseaseDetectionDashboard> createState() =>
      _DiseaseDetectionDashboardState();
}

class _DiseaseDetectionDashboardState extends State<DiseaseDetectionDashboard> {
  final DetectionService _service = DetectionService.instance;
  List<ScanRecord> _scans = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _service.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    _service.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data = await _service.getHistory();
      if (!mounted) return;
      setState(() {
        _scans = data;
        _error = null;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load your recent scans.';
        _loading = false;
      });
    }
  }

  void _startScan() =>
      Navigator.push(context, ddRoute(const ScanGuidelines(), 'guidelines'));

  void _openHistory() =>
      Navigator.push(context, ddRoute(const DetectionHistory(), 'history'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      body: RefreshIndicator(
        color: DDColors.primary,
        onRefresh: _load,
        child: ListView(
          padding: EdgeInsets.zero,
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildScanCard(),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.tips_and_updates_rounded,
                          label: 'Scan Guidelines',
                          onTap: _startScan,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.history_rounded,
                          label: 'Detection History',
                          onTap: _openHistory,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const SectionTitle('Learn About Conditions'),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: DetectionData.diseases.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final d = DetectionData.diseases[i];
                        return ActionChip(
                          avatar: Icon(
                            d.icon,
                            size: 18,
                            color: DDColors.primary,
                          ),
                          label: Text(d.name.split(' (').first),
                          labelStyle: const TextStyle(
                            color: DDColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: DDColors.primary.withOpacity(0.25),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            ddRoute(DiseaseInformation(disease: d), 'info'),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  SectionTitle(
                    'Recent Scans',
                    trailing: _scans.isEmpty
                        ? null
                        : TextButton(
                            onPressed: _openHistory,
                            child: const Text('View all'),
                          ),
                  ),
                  _buildRecent(),
                  const SizedBox(height: 20),
                  const DisclaimerBanner(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(16, top + 8, 16, 28),
      decoration: const BoxDecoration(
        gradient: DDColors.gradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (Navigator.of(context).canPop())
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                )
              else
                const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Skin Disease Detection',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                onPressed: _openHistory,
                icon: const Icon(Icons.history_rounded, color: Colors.white),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 18),
            child: Text(
              'AI-assisted skin analysis to help you understand changes in your skin.',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 13.5,
                height: 1.4,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: _StatTile(
                    icon: Icons.document_scanner_rounded,
                    label: 'Total scans',
                    value: _loading ? '…' : '${_scans.length}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatTile(
                    icon: Icons.event_rounded,
                    label: 'Last scan',
                    value: _loading || _scans.isEmpty
                        ? '—'
                        : formatDate(_scans.first.date),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanCard() {
    return DDCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: DDColors.gradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.camera_alt_rounded,
              color: Colors.white,
              size: 34,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Start a New Scan',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: DDColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Take or upload a clear photo of the affected skin area to get an AI-based estimate.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: DDColors.textMuted,
            ),
          ),
          const SizedBox(height: 18),
          DDPrimaryButton(
            label: 'Begin Scan',
            icon: Icons.arrow_forward_rounded,
            onPressed: _startScan,
          ),
        ],
      ),
    );
  }

  Widget _buildRecent() {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(
          child: CircularProgressIndicator(color: DDColors.primary),
        ),
      );
    }
    if (_error != null) {
      return DDErrorState(
        message: _error!,
        onRetry: () {
          setState(() => _loading = true);
          _load();
        },
      );
    }
    if (_scans.isEmpty) {
      return DDCard(
        child: DDEmptyState(
          icon: Icons.photo_camera_back_rounded,
          title: 'No scans yet',
          message:
              'Your scan results will appear here after your first analysis.',
          actionLabel: 'Start first scan',
          onAction: _startScan,
        ),
      );
    }
    return Column(
      children: _scans
          .take(3)
          .map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ScanTile(
                record: r,
                onTap: () => Navigator.push(
                  context,
                  ddRoute(ScanReportDetails(record: r), 'report'),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 11.5,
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

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DDCard(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: DDColors.primaryLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: DDColors.primary),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
              color: DDColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

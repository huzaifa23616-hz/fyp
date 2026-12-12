// lib/screens/detection_history.dart

import 'package:flutter/material.dart';

import 'disease_detection_common.dart';
import 'scan_guidelines.dart';
import 'scan_report_details.dart';

class DetectionHistory extends StatefulWidget {
  const DetectionHistory({super.key});

  @override
  State<DetectionHistory> createState() => _DetectionHistoryState();
}

class _DetectionHistoryState extends State<DetectionHistory> {
  final DetectionService _service = DetectionService.instance;
  List<ScanRecord> _all = [];
  bool _loading = true;
  String? _error;
  String _query = '';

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
        _all = data;
        _error = null;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load your scan history.';
        _loading = false;
      });
    }
  }

  List<ScanRecord> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _all;
    return _all
        .where((r) =>
            r.condition.name.toLowerCase().contains(q) ||
            r.bodyArea.toLowerCase().contains(q))
        .toList();
  }

  Future<bool> _confirm(String title, String message, String action) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(action, style: const TextStyle(color: DDColors.danger)),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _clearAll() async {
    final ok = await _confirm(
      'Clear all history?',
      'All saved scans will be removed. This cannot be undone.',
      'Clear all',
    );
    if (!ok) return;
    await _service.clearHistory();
    if (mounted) ddSnack(context, 'History cleared');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DDColors.background,
      appBar: ddAppBar(
        'Detection History',
        actions: [
          if (_all.isNotEmpty)
            IconButton(
              tooltip: 'Clear all',
              onPressed: _clearAll,
              icon: const Icon(Icons.delete_sweep_rounded),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: DDColors.primary),
      );
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: DDErrorState(
            message: _error!,
            onRetry: () {
              setState(() => _loading = true);
              _load();
            },
          ),
        ),
      );
    }
    if (_all.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: DDEmptyState(
            icon: Icons.history_toggle_off_rounded,
            title: 'No scan history',
            message:
                'Once you analyze a skin image, your results will be saved here for easy reference.',
            actionLabel: 'Start a scan',
            onAction: () => Navigator.push(
              context,
              ddRoute(const ScanGuidelines(), 'guidelines'),
            ),
          ),
        ),
      );
    }

    final items = _filtered;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search by condition or body area',
              prefixIcon:
                  const Icon(Icons.search_rounded, color: DDColors.primary),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 8),
          child: Row(
            children: [
              Text(
                '${items.length} ${items.length == 1 ? 'scan' : 'scans'}',
                style: const TextStyle(
                  color: DDColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Text(
                'Swipe left to delete',
                style: TextStyle(color: DDColors.textMuted, fontSize: 12),
              ),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: DDEmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No matching scans',
                    message: 'Try a different condition name or body area.',
                  ),
                )
              : RefreshIndicator(
                  color: DDColors.primary,
                  onRefresh: _load,
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final r = items[i];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Dismissible(
                          key: ValueKey(r.id),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) => _confirm(
                            'Delete this scan?',
                            'This scan will be removed from your history.',
                            'Delete',
                          ),
                          onDismissed: (_) {
                            // Remove locally first so the Dismissible leaves the tree.
                            setState(() => _all.removeWhere((x) => x.id == r.id));
                            _service.deleteScan(r.id);
                            ddSnack(context, 'Scan deleted');
                          },
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 24),
                            decoration: BoxDecoration(
                              color: DDColors.danger,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.delete_rounded,
                                color: Colors.white),
                          ),
                          child: ScanTile(
                            record: r,
                            onTap: () => Navigator.push(
                              context,
                              ddRoute(ScanReportDetails(record: r), 'report'),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

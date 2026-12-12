import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../SkinDisease/dermatologist_locator.dart';
import 'skin_care_common.dart';

const _apiOrigin = String.fromEnvironment(
  'SKINCARE_API_ORIGIN',
  defaultValue: 'http://127.0.0.1:8765',
);

const _profiles = {
  'unsure': 'Unsure',
  'dry': 'Dry',
  'oily': 'Oily',
  'combination': 'Combination',
  'normal': 'Normal',
  'sensitive': 'Sensitive',
};

const _products = {
  'gentle_gel': 'Gentle gel cleanser',
  'gentle_cream': 'Gentle cream cleanser',
  'light_lotion': 'Fragrance-free lightweight moisturizer',
  'cream': 'Fragrance-free cream moisturizer',
  'light_sunscreen': 'Lightweight broad-spectrum SPF 30+ sunscreen',
  'cream_sunscreen': 'Cream broad-spectrum SPF 30+ sunscreen',
};

class AiSkincarePlanScreen extends StatefulWidget {
  const AiSkincarePlanScreen({super.key});

  @override
  State<AiSkincarePlanScreen> createState() => _AiSkincarePlanScreenState();
}

class _AiSkincarePlanScreenState extends State<AiSkincarePlanScreen> {
  late String _profile;
  final _notes = TextEditingController();
  String _feel = 'choose';
  final _concerns = <String>{};
  final _completed = <String>{};
  bool _outdoors = false;

  static const _concernOptions = ['Dryness', 'Shine', 'Sensitivity'];
  static const _feelOptions = {
    'choose': 'Choose an answer',
    'tight': 'Tight or dry',
    'shiny': 'Shiny across most areas',
    'mixed': 'Shiny in some areas, dry in others',
    'comfortable': 'Comfortable',
    'unknown': 'I am not sure',
  };

  String get _selectedProfile {
    if (_profile != 'unsure') return _profile;
    return switch (_feel) {
      'tight' => 'dry',
      'shiny' => 'oily',
      'mixed' => 'combination',
      'comfortable' => 'normal',
      _ => 'unsure',
    };
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  void _edit(VoidCallback change) => setState(() {
    change();
    _plan = null;
    _completed.clear();
    _error = null;
  });

  void _applyNotes() {
    final notes = _notes.text.toLowerCase();
    bool mentions(String terms) => RegExp('\\b(?:$terms)\\b').hasMatch(notes);
    _edit(() {
      if (mentions('dry|dryness|tight|flaky')) _concerns.add('Dryness');
      if (mentions('oily|oiliness|shiny|shine')) _concerns.add('Shine');
      if (mentions('sensitive|sensitivity')) _concerns.add('Sensitivity');
      if (mentions('outdoors|outdoor|sunlight|cricket|swim|swimming')) {
        _outdoors = true;
      }
      if (_profile == 'unsure' && _feel == 'choose') {
        final dry = _concerns.contains('Dryness');
        final shiny = _concerns.contains('Shine');
        _feel = dry && shiny
            ? 'mixed'
            : dry
            ? 'tight'
            : shiny
            ? 'shiny'
            : 'choose';
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Review the answers filled from your notes.'),
      ),
    );
  }

  bool _loading = false;
  String? _error;
  Map<String, String>? _plan;

  @override
  void initState() {
    super.initState();
    final assessment = SkinCareData.skinType.toLowerCase();
    _profile = SkinCareData.assessmentDone && _profiles.containsKey(assessment)
        ? assessment
        : 'unsure';
  }

  Future<void> _generate() async {
    setState(() {
      _loading = true;
      _error = null;
      _plan = null;
    });

    try {
      // The server generates all fictional profiles together. The selected
      // profile and outdoor preference stay on the device.
      final response = await http
          .get(Uri.parse('$_apiOrigin/skincare/plans'))
          .timeout(const Duration(seconds: 35));
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      if (!mounted) return;
      if (response.statusCode != 200) {
        setState(() {
          _error =
              body['error'] as String? ?? 'The plan service is unavailable.';
        });
        return;
      }

      final plans = body['plans'] as Map<String, dynamic>;
      final plan = Map<String, String>.from(plans[_selectedProfile] as Map);
      if (plan.length != 3 ||
          plan['cleanser']?.startsWith('gentle_') != true ||
          !const ['light_lotion', 'cream'].contains(plan['moisturizer']) ||
          !const [
            'light_sunscreen',
            'cream_sunscreen',
          ].contains(plan['sunscreen']) ||
          plan.values.any((id) => !_products.containsKey(id))) {
        throw const FormatException('Invalid plan');
      }
      setState(() => _plan = plan);
    } on TimeoutException {
      if (mounted) {
        setState(() => _error = 'The plan request timed out. Try again.');
      }
    } on Exception {
      if (mounted) {
        setState(
          () => _error = 'Could not load a plan. Check the demo server.',
        );
      }
    } on TypeError {
      if (mounted) {
        setState(() => _error = 'The server returned an invalid plan.');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _product(String category) => _products[_plan![category]]!;

  Widget _step(String id, String product, String instruction) =>
      CheckboxListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(product),
        subtitle: Text(instruction),
        value: _completed.contains(id),
        onChanged: (done) => setState(() {
          if (done == true) {
            _completed.add(id);
          } else {
            _completed.remove(id);
          }
        }),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kBackground,
    appBar: skinCareAppBar(context, 'Skin Care', showHome: false),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Your skincare plan',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text(
                'Answer a few questions or add a note to help build your routine.',
              ),
              const SizedBox(height: 24),
              AppCard(
                child: Column(
                  children: [
                    TextField(
                      controller: _notes,
                      enabled: !_loading,
                      maxLength: 400,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Describe your skin and habits (optional)',
                        hintText:
                            'My cheeks feel dry and I play cricket outdoors.',
                      ),
                      onChanged: (_) {
                        if (_plan != null) _edit(() {});
                      },
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _loading ? null : _applyNotes,
                        child: const Text('Use notes to fill answers'),
                      ),
                    ),
                    const Text(
                      'Notes stay on this device. Review the suggested answers before generating.',
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      key: ValueKey(_feel),
                      initialValue: _feel,
                      decoration: const InputDecoration(
                        labelText: 'How does your skin usually feel?',
                      ),
                      items: [
                        for (final entry in _feelOptions.entries)
                          DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value),
                          ),
                      ],
                      onChanged: _loading
                          ? null
                          : (value) => _edit(() => _feel = value ?? 'choose'),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _profile,
                      decoration: const InputDecoration(
                        labelText: 'Known skin type (optional)',
                      ),
                      items: [
                        for (final profile in _profiles.entries)
                          DropdownMenuItem(
                            value: profile.key,
                            child: Text(profile.value),
                          ),
                      ],
                      onChanged: _loading
                          ? null
                          : (value) =>
                                _edit(() => _profile = value ?? 'unsure'),
                    ),
                    const SizedBox(height: 16),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Which concerns would you like to address?'),
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final concern in _concernOptions)
                          FilterChip(
                            label: Text(concern),
                            selected: _concerns.contains(concern),
                            onSelected: _loading
                                ? null
                                : (selected) => _edit(() {
                                    if (selected) {
                                      _concerns.add(concern);
                                    } else {
                                      _concerns.remove(concern);
                                    }
                                  }),
                          ),
                      ],
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('I regularly spend time outdoors'),
                      value: _outdoors,
                      onChanged: _loading
                          ? null
                          : (value) => _edit(() => _outdoors = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GradientButton(
                label: _loading ? 'Preparing your plan…' : 'Generate plan',
                icon: Icons.auto_awesome_outlined,
                onPressed: _loading ? null : _generate,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              if (_plan != null) ...[
                const SizedBox(height: 24),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your assessment',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text('Routine profile: ${_profiles[_selectedProfile]}'),
                      if (_concerns.isNotEmpty)
                        Text('Concerns you selected: ${_concerns.join(', ')}'),
                      if (_concerns.contains('Sensitivity'))
                        const Text(
                          'Check the label and introduce new products gradually.',
                        ),
                      const Divider(),
                      Text(
                        'Morning',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      _step(
                        'morning-moisturizer',
                        _product('moisturizer'),
                        'Morning. Apply as directed on the label.',
                      ),
                      _step(
                        'daytime-sunscreen',
                        _product('sunscreen'),
                        _outdoors
                            ? 'Before outdoor activity. Follow the label for amount, reapplication, and water resistance.'
                            : 'During the day. Follow the label for application and reapplication.',
                      ),
                      const Divider(),
                      Text(
                        'Evening',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      _step(
                        'evening-cleanser',
                        _product('cleanser'),
                        'Each evening. Cleanse gently and rinse with lukewarm water.',
                      ),
                      _step(
                        'evening-moisturizer',
                        _product('moisturizer'),
                        'Evening. Apply as directed on the label.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'The plan uses product types and your reported concerns. It cannot diagnose a condition or prescribe medication.',
                ),
                AppCard(
                  child: Column(
                    children: [
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: Text(
                          'Routine checklist (${_completed.length}/4)',
                        ),
                        subtitle: const Text(
                          'Check off steps above as you complete them.',
                        ),
                        children: [
                          TextButton(
                            onPressed: _completed.isEmpty
                                ? null
                                : () => setState(_completed.clear),
                            child: const Text('Reset checklist'),
                          ),
                        ],
                      ),
                      const ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: Text('What to check on the labels'),
                        children: [
                          ListTile(
                            title: Text(
                              'Check the ingredient list for anything you already avoid.',
                            ),
                          ),
                          ListTile(
                            title: Text(
                              'Look for directions on application and sunscreen reapplication.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SecondaryButton(
                  label: 'Find a dermatologist',
                  icon: Icons.medical_services_outlined,
                  onPressed: () => DermatologistLocator.open(context),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}

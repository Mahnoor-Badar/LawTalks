import 'dart:async';

import 'package:material_ui/material_ui.dart';

const Color ink = Color(0xFF080D18);
const Color navy = Color(0xFF14294A);
const Color navyCard = Color(0xFF203756);
const Color peach = Color(0xFFFFB99D);
const Color ivory = Color(0xFFF4F0E9);
const Color muted = Color(0xFFB8C2D0);
const Color border = Color(0xFF344A66);

void main() => runApp(const LawTalksApp());

class LawTalksApp extends StatelessWidget {
  const LawTalksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LawTalks: Sarak Or Qanoon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: ColorScheme.fromSeed(
          seedColor: peach,
          brightness: Brightness.dark,
          primary: peach,
          surface: navy,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF101B2C),
          labelStyle: const TextStyle(color: muted, fontSize: 14),
          hintStyle: const TextStyle(color: Color(0xFF8190A3), fontSize: 13),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: peach, width: 1.5),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openAssessment(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const IncidentAssessmentPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ink,
      body: LayoutBuilder(
        builder: (context, viewport) {
          final compact = viewport.maxWidth < 760;
          return SingleChildScrollView(
            child: Column(
              children: [
                _HeroSection(
                  compact: compact,
                  onStart: () => _openAssessment(context),
                ),
                _FeaturesSection(compact: compact),
                const _Footer(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  final bool compact;
  final VoidCallback onStart;
  const _HeroSection({required this.compact, required this.onStart});

  @override
  Widget build(BuildContext context) {
    final heroHeight = compact ? 690.0 : 650.0;

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/lawtalks_hero.png',
            fit: BoxFit.cover,
            alignment: compact ? Alignment.centerRight : Alignment.center,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  ink.withValues(alpha: 0.24),
                  ink.withValues(alpha: 0.12),
                  ink.withValues(alpha: 0.02),
                ],
                stops: const [0.0, 0.58, 1.0],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ink.withValues(alpha: 0.62),
                  Colors.transparent,
                  ink.withValues(alpha: 0.76),
                ],
                stops: const [0.0, 0.42, 1.0],
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: compact ? 22 : 58),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    _Header(compact: compact, onStart: onStart),
                    const Spacer(),
                    SizedBox(
                      width: compact ? 420 : 520,
                      child: _HeroCopy(onStart: onStart),
                    ),
                    const Spacer(),
                    const Text(
                      'PUNJAB  /  ISLAMABAD CAPITAL TERRITORY',
                      style: TextStyle(
                        color: Color(0xFFD4D8DF),
                        fontSize: 10,
                        letterSpacing: 1.25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final bool compact;
  final VoidCallback onStart;
  const _Header({required this.compact, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.balance_rounded, color: peach, size: 25),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LawTalks',
              style: TextStyle(
                color: ivory,
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            Text(
              'SARAK OR QANOON',
              style: TextStyle(
                color: peach,
                fontSize: 9,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (!compact) ...[
          const _HeaderLink('Features'),
          const SizedBox(width: 25),
          const _HeaderLink('How it works'),
          const SizedBox(width: 28),
        ],
        FilledButton(
          onPressed: onStart,
          style: FilledButton.styleFrom(
            backgroundColor: peach,
            foregroundColor: ink,
            minimumSize: const Size(128, 48),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            shape: const StadiumBorder(),
            textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
          ),
          child: const Text('Get started'),
        ),
      ],
    );
  }
}

class _HeaderLink extends StatelessWidget {
  final String label;
  const _HeaderLink(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(color: Color(0xFFE1E5EB), fontSize: 13),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final VoidCallback onStart;
  const _HeroCopy({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'YOUR LEGAL COMPANION',
          style: TextStyle(
            color: peach,
            fontSize: 11,
            letterSpacing: 2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 17),
        const Text(
          'Know the law, on\nevery road you\ntake.',
          style: TextStyle(
            fontFamily: 'cursive',
            fontSize: 49,
            height: 1.08,
            letterSpacing: -0.6,
            fontWeight: FontWeight.w700,
            color: ivory,
          ),
        ),
        const SizedBox(height: 17),
        const SizedBox(
          width: 410,
          child: Text(
            'Clear, source-based legal guidance after a road accident. Understand your rights and what to do next.',
            style: TextStyle(color: Color(0xFFD1D7E0), fontSize: 14, height: 1.7),
          ),
        ),
        const SizedBox(height: 25),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: onStart,
              style: FilledButton.styleFrom(
                backgroundColor: peach,
                foregroundColor: ink,
                minimumSize: const Size(220, 54),
                padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 16),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              child: const Text('Start incident assessment'),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: ivory,
                side: const BorderSide(color: Color(0xFF9AA7B8)),
                minimumSize: const Size(160, 54),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 13),
              ),
              child: const Text('Explore features'),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeaturesSection extends StatelessWidget {
  final bool compact;
  const _FeaturesSection({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: navy,
      padding: EdgeInsets.fromLTRB(compact ? 22 : 58, 42, compact ? 22 : 58, 30),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1124),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Legal clarity, made simple.',
                style: TextStyle(
                  fontFamily: 'cursive',
                  fontSize: 31,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: ivory,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Four focused steps from incident details to a clear case brief.',
                style: TextStyle(color: muted, fontSize: 13),
              ),
              const SizedBox(height: 25),
              FeatureCarousel(compact: compact),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureCarousel extends StatefulWidget {
  final bool compact;
  const FeatureCarousel({super.key, required this.compact});

  @override
  State<FeatureCarousel> createState() => _FeatureCarouselState();
}

class _FeatureCarouselState extends State<FeatureCarousel> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _page = 0;

  final List<_Feature> _features = const [
    _Feature(Icons.assignment_outlined, 'Smart incident intake',
        'A guided assessment gathers the accident details needed for legal research.'),
    _Feature(Icons.travel_explore_rounded, 'AI legal research',
        'A single research agent checks potentially relevant laws for your jurisdiction.'),
    _Feature(Icons.fact_check_outlined, 'Source-verified guidance',
        'Understand relevant provisions, practical next steps, and official references.'),
    _Feature(Icons.picture_as_pdf_outlined, 'Downloadable case brief',
        'Create a concise, lawyer-shareable PDF of your incident and research.'),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted || !_controller.hasClients) return;
      _controller.animateToPage(
        (_page + 1) % _features.length,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    _controller.animateToPage(
      (index + _features.length) % _features.length,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  Widget _featureCard(_Feature feature) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: navyCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF3B5270)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(feature.icon, color: peach, size: 22),
          const SizedBox(height: 13),
          Text(
            feature.title,
            style: const TextStyle(
              color: ivory,
              fontFamily: 'cursive',
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            feature.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFFC4CEDB), fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 170,
          child: PageView.builder(
            controller: _controller,
            itemCount: _features.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (context, index) {
              if (widget.compact) {
                return Padding(
                  padding: const EdgeInsets.only(right: 2),
                  child: _featureCard(_features[index]),
                );
              }
              return Row(
                children: [
                  Expanded(child: _featureCard(_features[index])),
                  const SizedBox(width: 13),
                  Expanded(child: _featureCard(_features[(index + 1) % _features.length])),
                  const SizedBox(width: 13),
                  Expanded(child: _featureCard(_features[(index + 2) % _features.length])),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () => _goTo(_page - 1),
              icon: const Icon(Icons.chevron_left_rounded, size: 27),
              color: ivory,
              tooltip: 'Previous slide',
            ),
            ...List.generate(_features.length, (index) {
              final active = index == _page;
              return GestureDetector(
                onTap: () => _goTo(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? peach : const Color(0xFF71839A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }),
            IconButton(
              onPressed: () => _goTo(_page + 1),
              icon: const Icon(Icons.chevron_right_rounded, size: 27),
              color: ivory,
              tooltip: 'Next slide',
            ),
          ],
        ),
      ],
    );
  }
}

class _Feature {
  final IconData icon;
  final String title;
  final String description;
  const _Feature(this.icon, this.title, this.description);
}

class IncidentAssessmentPage extends StatefulWidget {
  const IncidentAssessmentPage({super.key});

  @override
  State<IncidentAssessmentPage> createState() => _IncidentAssessmentPageState();
}

class _IncidentAssessmentPageState extends State<IncidentAssessmentPage> {
  final _formKey = GlobalKey<FormState>();
  final _location = TextEditingController();
  final _description = TextEditingController();
  final _injuryDetails = TextEditingController();
  final _policeDetails = TextEditingController();
  final _hospitalDetails = TextEditingController();
  final _otherRole = TextEditingController();

  String _language = 'English';
  String? _jurisdiction = 'Punjab';
  String? _role;
  String? _accidentType;
  DateTime? _accidentDate;
  TimeOfDay? _accidentTime;
  bool _hasInjuries = false;
  bool _hasDeath = false;
  bool _propertyDamage = false;
  bool _policeContacted = false;
  bool _firRegistered = false;
  bool _hospitalVisited = false;
  bool _responsibilityDisputed = false;
  bool _immediateDanger = false;
  bool _medicalHelpNeeded = false;
  bool _submitted = false;

  @override
  void dispose() {
    _location.dispose();
    _description.dispose();
    _injuryDetails.dispose();
    _policeDetails.dispose();
    _hospitalDetails.dispose();
    _otherRole.dispose();
    super.dispose();
  }

  String _dateLabel() {
    if (_accidentDate == null) return 'Select accident date';
    return '${_accidentDate!.day.toString().padLeft(2, '0')}/'
        '${_accidentDate!.month.toString().padLeft(2, '0')}/'
        '${_accidentDate!.year}';
  }

  String _timeLabel() {
    if (_accidentTime == null) return 'Select approximate time';
    return _accidentTime!.format(context);
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _accidentDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _accidentTime = picked);
  }

  void _submit() {
    setState(() => _submitted = false);
    if (!_formKey.currentState!.validate()) return;
    if (_jurisdiction == null || _role == null || _accidentType == null ||
        _accidentDate == null || _accidentTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete the jurisdiction, role, accident type, date and time.'),
        ),
      );
      return;
    }
    setState(() => _submitted = true);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: navy,
        title: const Text('Assessment details captured'),
        content: const Text(
          'Your form is complete. Backend saving and AI legal research will be connected in the next development stage. No legal conclusion has been generated yet.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String number, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: peach,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              number,
              style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 15),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'cursive',
                    color: ivory,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _choiceGroup({
    required String label,
    required List<String> options,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: ivory, fontSize: 14, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: options.map((option) {
            final selected = value == option;
            return ChoiceChip(
              label: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                child: Text(option, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ),
              selected: selected,
              onSelected: (_) => onChanged(option),
              selectedColor: peach,
              backgroundColor: const Color(0xFF101B2C),
              side: BorderSide(color: selected ? peach : border),
              labelStyle: TextStyle(color: selected ? ink : ivory),
              showCheckmark: false,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _toggleTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: const Color(0xFF101B2C),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeThumbColor: peach,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
        title: Text(title, style: const TextStyle(color: ivory, fontSize: 14, fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 11)),
      ),
    );
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    String? hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: ivory, fontSize: 14),
      decoration: InputDecoration(labelText: label, hintText: hint),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760;
    final contentWidth = width < 900 ? width : 820.0;

    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        foregroundColor: ivory,
        elevation: 0,
        titleSpacing: compact ? 12 : 30,
        title: const Row(
          children: [
            Icon(Icons.balance_rounded, color: peach, size: 25),
            SizedBox(width: 9),
            Text('LawTalks', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_rounded, size: 19),
              label: const Text('Home', style: TextStyle(fontSize: 14)),
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(compact ? 17 : 28, 22, compact ? 17 : 28, 50),
          child: SizedBox(
            width: contentWidth,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: navy,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('STEP 1  /  INCIDENT INTAKE',
                            style: TextStyle(color: peach, fontSize: 11, letterSpacing: 1.7, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 12),
                        const Text(
                          'Tell us what happened.',
                          style: TextStyle(fontFamily: 'cursive', color: ivory, fontSize: 34, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Share the details of the road accident. This information will help prepare relevant legal research.',
                          style: TextStyle(color: muted, fontSize: 14, height: 1.6),
                        ),
                        const SizedBox(height: 20),
                        _choiceGroup(
                          label: 'Choose language / زبان منتخب کریں',
                          options: const ['English', 'اردو'],
                          value: _language == 'English' ? 'English' : 'اردو',
                          onChanged: (v) => setState(() => _language = v == 'اردو' ? 'Urdu' : 'English'),
                        ),
                      ],
                    ),
                  ),

                  _sectionTitle('01', 'Where did it happen?', 'Select the legal jurisdiction and provide the location.'),
                  DropdownButtonFormField<String>(
                    initialValue: _jurisdiction,
                    decoration: const InputDecoration(labelText: 'Jurisdiction'),
                    items: const [
                      DropdownMenuItem(value: 'Punjab', child: Text('Punjab, Pakistan')),
                      DropdownMenuItem(value: 'Islamabad', child: Text('Islamabad Capital Territory')),
                    ],
                    onChanged: (value) => setState(() => _jurisdiction = value),
                  ),
                  const SizedBox(height: 14),
                  _textField(_location, 'Accident location', hint: 'Area, road, city or nearest landmark',
                      validator: (v) => v == null || v.trim().isEmpty ? 'Please enter the accident location.' : null),

                  _sectionTitle('02', 'When did it happen?', 'Provide the date and approximate time.'),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_month_rounded),
                        label: Text(_dateLabel()),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: ivory,
                          side: const BorderSide(color: border),
                          minimumSize: const Size(210, 52),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _pickTime,
                        icon: const Icon(Icons.schedule_rounded),
                        label: Text(_timeLabel()),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: ivory,
                          side: const BorderSide(color: border),
                          minimumSize: const Size(210, 52),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        ),
                      ),
                    ],
                  ),

                  _sectionTitle('03', 'Your role and accident type', 'Tell us how you were involved.'),
                  _choiceGroup(
                    label: 'Your role',
                    options: const ['Driver', 'Passenger', 'Pedestrian', 'Cyclist', 'Motorcyclist', 'Vehicle owner', 'Other'],
                    value: _role,
                    onChanged: (v) => setState(() => _role = v),
                  ),
                  if (_role == 'Other') ...[
                    const SizedBox(height: 13),
                    _textField(_otherRole, 'Please specify your role'),
                  ],
                  const SizedBox(height: 20),
                  _choiceGroup(
                    label: 'Accident type',
                    options: const ['Vehicle collision', 'Hit and run', 'Pedestrian accident', 'Motorcycle accident', 'Other'],
                    value: _accidentType,
                    onChanged: (v) => setState(() => _accidentType = v),
                  ),

                  _sectionTitle('04', 'Describe the incident', 'Include what happened before, during and after the accident.'),
                  _textField(
                    _description,
                    'Incident description',
                    hint: 'Describe the sequence of events, vehicles involved and any other relevant details...',
                    maxLines: 5,
                    validator: (v) => v == null || v.trim().length < 15
                        ? 'Please provide at least 15 characters.'
                        : null,
                  ),

                  _sectionTitle('05', 'Impact and injuries', 'Select everything that applies.'),
                  _toggleTile(
                    title: 'Someone was injured',
                    subtitle: 'One or more people sustained injuries.',
                    value: _hasInjuries,
                    onChanged: (v) => setState(() => _hasInjuries = v),
                  ),
                  if (_hasInjuries) ...[
                    const SizedBox(height: 8),
                    _textField(_injuryDetails, 'Injury details', hint: 'Describe injuries and who was affected', maxLines: 3),
                    const SizedBox(height: 12),
                  ],
                  _toggleTile(
                    title: 'A fatality occurred',
                    subtitle: 'Someone died as a result of the incident.',
                    value: _hasDeath,
                    onChanged: (v) => setState(() => _hasDeath = v),
                  ),
                  _toggleTile(
                    title: 'Property or vehicle damage',
                    subtitle: 'A vehicle or other property was damaged.',
                    value: _propertyDamage,
                    onChanged: (v) => setState(() => _propertyDamage = v),
                  ),

                  _sectionTitle('06', 'Police and medical response', 'Tell us whether authorities or medical services were involved.'),
                  _toggleTile(
                    title: 'Police were contacted',
                    subtitle: 'Police attended or were informed about the accident.',
                    value: _policeContacted,
                    onChanged: (v) => setState(() => _policeContacted = v),
                  ),
                  if (_policeContacted) ...[
                    _toggleTile(
                      title: 'An FIR was registered',
                      subtitle: 'A First Information Report was recorded.',
                      value: _firRegistered,
                      onChanged: (v) => setState(() => _firRegistered = v),
                    ),
                    if (_firRegistered) ...[
                      const SizedBox(height: 8),
                      _textField(_policeDetails, 'FIR number or police station details',
                          hint: 'Enter only details you are comfortable sharing'),
                      const SizedBox(height: 12),
                    ],
                  ],
                  _toggleTile(
                    title: 'Hospital or medical facility was visited',
                    subtitle: 'Someone received medical assessment or treatment.',
                    value: _hospitalVisited,
                    onChanged: (v) => setState(() => _hospitalVisited = v),
                  ),
                  if (_hospitalVisited) ...[
                    const SizedBox(height: 8),
                    _textField(_hospitalDetails, 'Hospital / medical details', maxLines: 2),
                    const SizedBox(height: 12),
                  ],

                  _sectionTitle('07', 'Responsibility and immediate safety', 'These answers help identify urgent concerns and disputed facts.'),
                  _toggleTile(
                    title: 'Responsibility is disputed',
                    subtitle: 'People involved disagree about who caused the accident.',
                    value: _responsibilityDisputed,
                    onChanged: (v) => setState(() => _responsibilityDisputed = v),
                  ),
                  _toggleTile(
                    title: 'There is immediate danger',
                    subtitle: 'The scene is unsafe or there is an ongoing risk.',
                    value: _immediateDanger,
                    onChanged: (v) => setState(() => _immediateDanger = v),
                  ),
                  _toggleTile(
                    title: 'Medical help is still needed',
                    subtitle: 'Someone needs urgent medical attention.',
                    value: _medicalHelpNeeded,
                    onChanged: (v) => setState(() => _medicalHelpNeeded = v),
                  ),

                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: const Color(0xFF241F25),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF795A51)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline_rounded, color: peach, size: 22),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'If anyone is in immediate danger or needs urgent medical attention, contact local emergency services first. LawTalks is an information tool, not an emergency service or a substitute for a lawyer.',
                            style: TextStyle(color: ivory, fontSize: 12, height: 1.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 21),
                      label: const Text('Review incident details'),
                      style: FilledButton.styleFrom(
                        backgroundColor: peach,
                        foregroundColor: ink,
                        minimumSize: const Size(double.infinity, 58),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  if (_submitted)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text('Form validation completed.', style: TextStyle(color: peach)),
                    ),
                  const SizedBox(height: 14),
                  const Center(
                    child: Text(
                      'Your information is not submitted to a server in this prototype.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Text(
        'LawTalks provides general legal information, not legal representation or emergency services. In an emergency, contact local emergency services.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color(0xFF8290A2), fontSize: 11, height: 1.5),
      ),
    );
  }
}

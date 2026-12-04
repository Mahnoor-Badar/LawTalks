import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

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

  void _openChat(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ChatPage()),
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
                  onChat: () => _openChat(context),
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
  final VoidCallback onChat;

  const _HeroSection({
    required this.compact,
    required this.onStart,
    required this.onChat,
  });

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
                      child: _HeroCopy(onStart: onStart, onChat: onChat),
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
  final VoidCallback onChat;

  const _HeroCopy({
    required this.onStart,
    required this.onChat,
  });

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
              onPressed: onChat,
              style: OutlinedButton.styleFrom(
                foregroundColor: ivory,
                side: const BorderSide(color: Color(0xFF9AA7B8)),
                minimumSize: const Size(160, 54),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 13),
              ),
              child: const Text('Ask LawTalks'),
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
    // Automatically targets port 8000 in GitHub Codespaces.
  String get _apiBaseUrl {
    final uri = Uri.base;

    if (uri.host.contains('-8080.app.github.dev')) {
      final backendHost = uri.host.replaceFirst(
        '-8080.app.github.dev',
        '-8000.app.github.dev',
      );
      return '${uri.scheme}://$backendHost';
    }

    return '${uri.scheme}://${uri.host}:8000';
  }

  bool _isSubmitting = false;
  final _formKey = GlobalKey<FormState>();
  final _location = TextEditingController();
  final _description = TextEditingController();
  final _injuryDetails = TextEditingController();
  final _policeDetails = TextEditingController();
  final _hospitalDetails = TextEditingController();
  final _otherRole = TextEditingController();

  // Stable language IDs: en, ur, urdish.
  String _language = 'urdish';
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

  // The keys are language-independent. Only the displayed text changes.
  static const Map<String, Map<String, String>> _copy = {
    'home': {
      'en': 'Home', 'ur': 'ہوم', 'urdish': 'Home',
    },
    'step': {
      'en': 'STEP 1  /  INCIDENT INTAKE',
      'ur': 'مرحلہ 1  /  حادثے کی معلومات',
      'urdish': 'STEP 1  /  Incident ki details',
    },
    'introTitle': {
      'en': 'Tell us what happened.',
      'ur': 'ہمیں بتائیں کہ کیا ہوا۔',
      'urdish': 'Batayein accident mein kya hua.',
    },
    'introBody': {
      'en': 'Share the details of the road accident. This information will help prepare relevant legal research.',
      'ur': 'سڑک کے حادثے کی تفصیلات بتائیں۔ یہ معلومات متعلقہ قانونی تحقیق تیار کرنے میں مدد دیں گی۔',
      'urdish': 'Road accident ki details share karein. Is se relevant laws par research karne mein madad milegi.',
    },
    'language': {
      'en': 'Choose language / زبان منتخب کریں',
      'ur': 'زبان منتخب کریں',
      'urdish': 'Apni language select karein',
    },
    'en': {'en': 'English', 'ur': 'English', 'urdish': 'English'},
    'ur': {'en': 'Urdu', 'ur': 'اردو', 'urdish': 'Urdu'},
    'urdish': {'en': 'Urdish', 'ur': 'اردش', 'urdish': 'Urdish'},
    's1': {'en': 'Where did it happen?', 'ur': 'حادثہ کہاں پیش آیا؟', 'urdish': 'Accident kahan hua?'},
    's1sub': {
      'en': 'Select the legal jurisdiction and provide the location.',
      'ur': 'قانونی دائرہ اختیار منتخب کریں اور مقام درج کریں۔',
      'urdish': 'Jurisdiction select karein aur accident ki location batayein.',
    },
    'jurisdiction': {'en': 'Jurisdiction', 'ur': 'قانونی دائرہ اختیار', 'urdish': 'Jurisdiction'},
    'punjab': {'en': 'Punjab, Pakistan', 'ur': 'پنجاب، پاکستان', 'urdish': 'Punjab, Pakistan'},
    'islamabad': {'en': 'Islamabad Capital Territory', 'ur': 'اسلام آباد کیپیٹل ٹیریٹری', 'urdish': 'Islamabad Capital Territory'},
    'location': {'en': 'Accident location', 'ur': 'حادثے کا مقام', 'urdish': 'Accident ki location'},
    'locationHint': {
      'en': 'Area, road, city or nearest landmark',
      'ur': 'علاقہ، سڑک، شہر یا قریبی معروف مقام',
      'urdish': 'Area, road, city ya qareebi landmark',
    },
    'locationError': {'en': 'Please enter the accident location.', 'ur': 'براہِ کرم حادثے کا مقام درج کریں۔', 'urdish': 'Accident ki location enter karein.'},
    's2': {'en': 'When did it happen?', 'ur': 'حادثہ کب پیش آیا؟', 'urdish': 'Accident kab hua?'},
    's2sub': {'en': 'Provide the date and approximate time.', 'ur': 'تاریخ اور اندازاً وقت بتائیں۔', 'urdish': 'Date aur approximate time batayein.'},
    'pickDate': {'en': 'Select accident date', 'ur': 'حادثے کی تاریخ منتخب کریں', 'urdish': 'Accident ki date select karein'},
    'pickTime': {'en': 'Select approximate time', 'ur': 'اندازاً وقت منتخب کریں', 'urdish': 'Approximate time select karein'},
    's3': {'en': 'Your role and accident type', 'ur': 'آپ کا کردار اور حادثے کی قسم', 'urdish': 'Aap ka role aur accident ki type'},
    's3sub': {'en': 'Tell us how you were involved.', 'ur': 'بتائیں کہ آپ حادثے میں کس حیثیت سے شامل تھے۔', 'urdish': 'Batayein aap accident mein kis role mein thay.'},
    'role': {'en': 'Your role', 'ur': 'آپ کا کردار', 'urdish': 'Aap ka role'},
    'driver': {'en': 'Driver', 'ur': 'ڈرائیور', 'urdish': 'Driver'},
    'passenger': {'en': 'Passenger', 'ur': 'مسافر', 'urdish': 'Passenger'},
    'pedestrian': {'en': 'Pedestrian', 'ur': 'پیدل چلنے والا', 'urdish': 'Pedestrian'},
    'cyclist': {'en': 'Cyclist', 'ur': 'سائیکل سوار', 'urdish': 'Cyclist'},
    'motorcyclist': {'en': 'Motorcyclist', 'ur': 'موٹر سائیکل سوار', 'urdish': 'Motorcyclist'},
    'vehicleOwner': {'en': 'Vehicle owner', 'ur': 'گاڑی کا مالک', 'urdish': 'Vehicle owner'},
    'other': {'en': 'Other', 'ur': 'دیگر', 'urdish': 'Other'},
    'otherRole': {'en': 'Please specify your role', 'ur': 'براہِ کرم اپنا کردار بتائیں', 'urdish': 'Apna role specify karein'},
    'accidentType': {'en': 'Accident type', 'ur': 'حادثے کی قسم', 'urdish': 'Accident ki type'},
    'collision': {'en': 'Vehicle collision', 'ur': 'گاڑیوں کا تصادم', 'urdish': 'Vehicle collision'},
    'hitRun': {'en': 'Hit and run', 'ur': 'ٹکر مار کر فرار ہونا', 'urdish': 'Hit and run'},
    'pedestrianAccident': {'en': 'Pedestrian accident', 'ur': 'پیدل چلنے والے کا حادثہ', 'urdish': 'Pedestrian accident'},
    'motorcycleAccident': {'en': 'Motorcycle accident', 'ur': 'موٹر سائیکل کا حادثہ', 'urdish': 'Motorcycle accident'},
    's4': {'en': 'Describe the incident', 'ur': 'حادثے کی تفصیل بیان کریں', 'urdish': 'Accident ki details batayein'},
    's4sub': {
      'en': 'Include what happened before, during and after the accident.',
      'ur': 'حادثے سے پہلے، دوران اور بعد میں پیش آنے والے واقعات بیان کریں۔',
      'urdish': 'Accident se pehle, during aur baad mein kya hua, explain karein.',
    },
    'description': {'en': 'Incident description', 'ur': 'حادثے کی تفصیل', 'urdish': 'Incident ki details'},
    'descriptionHint': {
      'en': 'Describe the sequence of events, vehicles involved and any other relevant details...',
      'ur': 'واقعات کی ترتیب، شامل گاڑیوں اور دیگر متعلقہ تفصیلات بیان کریں...',
      'urdish': 'Events kis order mein huay, kaunsi vehicles involved theen aur baqi relevant details batayein...',
    },
    'descriptionError': {'en': 'Please provide at least 15 characters.', 'ur': 'براہِ کرم کم از کم 15 حروف درج کریں۔', 'urdish': 'Kam az kam 15 characters enter karein.'},
    's5': {'en': 'Impact and injuries', 'ur': 'نقصان اور چوٹیں', 'urdish': 'Damage aur injuries'},
    's5sub': {'en': 'Select everything that applies.', 'ur': 'جو باتیں لاگو ہوتی ہیں، سب منتخب کریں۔', 'urdish': 'Jo options apply karte hain, un sab ko select karein.'},
    'injured': {'en': 'Someone was injured', 'ur': 'کسی کو چوٹ آئی', 'urdish': 'Kisi ko injury hui'},
    'injuredSub': {'en': 'One or more people sustained injuries.', 'ur': 'ایک یا زیادہ افراد زخمی ہوئے۔', 'urdish': 'Ek ya zyada log injured huay.'},
    'injuryDetails': {'en': 'Injury details', 'ur': 'چوٹوں کی تفصیل', 'urdish': 'Injury ki details'},
    'injuryHint': {'en': 'Describe injuries and who was affected', 'ur': 'چوٹوں اور متاثرہ افراد کی تفصیل بتائیں', 'urdish': 'Injuries aur affected person ki details batayein'},
    'fatality': {'en': 'A fatality occurred', 'ur': 'حادثے میں کسی کی موت ہوئی', 'urdish': 'Accident mein kisi ki death hui'},
    'fatalitySub': {'en': 'Someone died as a result of the incident.', 'ur': 'حادثے کے نتیجے میں کسی شخص کی موت ہوئی۔', 'urdish': 'Is accident ki wajah se kisi person ki death hui.'},
    'damage': {'en': 'Property or vehicle damage', 'ur': 'گاڑی یا املاک کو نقصان پہنچا', 'urdish': 'Vehicle ya property ko damage hua'},
    'damageSub': {'en': 'A vehicle or other property was damaged.', 'ur': 'گاڑی یا کسی دوسری املاک کو نقصان پہنچا۔', 'urdish': 'Kisi vehicle ya doosri property ko damage hua.'},
    's6': {'en': 'Police and medical response', 'ur': 'پولیس اور طبی امداد', 'urdish': 'Police aur medical response'},
    's6sub': {'en': 'Tell us whether authorities or medical services were involved.', 'ur': 'بتائیں کہ پولیس یا طبی خدمات شامل تھیں یا نہیں۔', 'urdish': 'Batayein police ya medical services involve hui theen ya nahi.'},
    'police': {'en': 'Police were contacted', 'ur': 'پولیس سے رابطہ کیا گیا', 'urdish': 'Police ko contact kiya gaya'},
    'policeSub': {'en': 'Police attended or were informed about the accident.', 'ur': 'پولیس موقع پر آئی یا اسے حادثے کی اطلاع دی گئی۔', 'urdish': 'Police site par aayi ya unhein accident ki information di gayi.'},
    'fir': {'en': 'An FIR was registered', 'ur': 'ایف آئی آر درج ہوئی', 'urdish': 'FIR register hui'},
    'firSub': {'en': 'A First Information Report was recorded.', 'ur': 'فرسٹ انفارمیشن رپورٹ درج کی گئی۔', 'urdish': 'First Information Report (FIR) record hui.'},
    'firDetails': {'en': 'FIR number or police station details', 'ur': 'ایف آئی آر نمبر یا تھانے کی تفصیلات', 'urdish': 'FIR number ya police station ki details'},
    'firHint': {'en': 'Enter only details you are comfortable sharing', 'ur': 'صرف وہ تفصیلات درج کریں جو آپ شیئر کرنا چاہتے ہیں', 'urdish': 'Sirf woh details dein jo aap share karna chahte hain.'},
    'hospital': {'en': 'Hospital or medical facility was visited', 'ur': 'ہسپتال یا طبی مرکز گئے', 'urdish': 'Hospital ya medical facility visit ki'},
    'hospitalSub': {'en': 'Someone received medical assessment or treatment.', 'ur': 'کسی شخص کا طبی معائنہ یا علاج ہوا۔', 'urdish': 'Kisi ka medical check-up ya treatment hua.'},
    'hospitalDetails': {'en': 'Hospital / medical details', 'ur': 'ہسپتال / طبی تفصیلات', 'urdish': 'Hospital / medical details'},
    's7': {'en': 'Responsibility and immediate safety', 'ur': 'ذمہ داری اور فوری حفاظت', 'urdish': 'Responsibility aur immediate safety'},
    's7sub': {'en': 'These answers help identify urgent concerns and disputed facts.', 'ur': 'ان جوابات سے فوری خطرات اور اختلافی حقائق کی نشاندہی میں مدد ملتی ہے۔', 'urdish': 'In answers se urgent concerns aur disputed facts identify karne mein madad milegi.'},
    'disputed': {'en': 'Responsibility is disputed', 'ur': 'ذمہ داری کے بارے میں اختلاف ہے', 'urdish': 'Responsibility par disagreement hai'},
    'disputedSub': {'en': 'People involved disagree about who caused the accident.', 'ur': 'حادثے میں شامل افراد اس بات سے متفق نہیں کہ حادثے کا سبب کون بنا۔', 'urdish': 'Involved log agree nahi karte ke accident kis ki wajah se hua.'},
    'danger': {'en': 'There is immediate danger', 'ur': 'فوری خطرہ موجود ہے', 'urdish': 'Abhi immediate danger hai'},
    'dangerSub': {'en': 'The scene is unsafe or there is an ongoing risk.', 'ur': 'حادثے کی جگہ غیر محفوظ ہے یا خطرہ ابھی بھی موجود ہے۔', 'urdish': 'Accident ki jagah unsafe hai ya abhi bhi risk mojood hai.'},
    'medicalHelp': {'en': 'Medical help is still needed', 'ur': 'ابھی بھی طبی مدد درکار ہے', 'urdish': 'Abhi bhi medical help chahiye'},
    'medicalHelpSub': {'en': 'Someone needs urgent medical attention.', 'ur': 'کسی کو فوری طبی امداد کی ضرورت ہے۔', 'urdish': 'Kisi ko urgent medical attention ki zaroorat hai.'},
    'emergency': {
      'en': 'If anyone is in immediate danger or needs urgent medical attention, contact local emergency services first. LawTalks is an information tool, not an emergency service or a substitute for a lawyer.',
      'ur': 'اگر کسی کو فوری خطرہ ہے یا فوری طبی امداد کی ضرورت ہے تو پہلے مقامی ایمرجنسی سروسز سے رابطہ کریں۔ LawTalks معلومات فراہم کرنے کا ذریعہ ہے، ایمرجنسی سروس یا وکیل کا متبادل نہیں۔',
      'urdish': 'Agar kisi ko immediate danger hai ya urgent medical attention chahiye, pehle local emergency services ko contact karein. LawTalks sirf information tool hai; emergency service ya lawyer ka substitute nahi.',
    },
    'review': {'en': 'Review incident details', 'ur': 'حادثے کی تفصیلات کا جائزہ لیں', 'urdish': 'Incident details review karein'},
    'completeRequired': {
      'en': 'Please complete the jurisdiction, role, accident type, date and time.',
      'ur': 'براہِ کرم دائرہ اختیار، کردار، حادثے کی قسم، تاریخ اور وقت مکمل کریں۔',
      'urdish': 'Jurisdiction, role, accident type, date aur time complete karein.',
    },
   'captured': {
  'en': 'Incident saved successfully',
  'ur': 'حادثے کی معلومات کامیابی سے محفوظ ہو گئیں',
  'urdish': 'Incident successfully save ho gaya hai',
},
'capturedBody': {
  'en': 'Your incident information has been successfully saved in the LawTalks database. AI legal research has not processed it yet.',
  'ur': 'آپ کی حادثے کی معلومات LawTalks ڈیٹابیس میں کامیابی سے محفوظ ہو گئی ہیں۔ AI قانونی تحقیق نے ابھی اس کا تجزیہ نہیں کیا۔',
  'urdish': 'Aap ki incident information LawTalks database mein successfully save ho gayi hai. AI legal research ne abhi isay process nahi kiya.',
},
    'continue': {'en': 'Continue', 'ur': 'جاری رکھیں', 'urdish': 'Continue'},
    'validated': {
      'en': 'Information successfully received by the backend.',
      'ur': 'معلومات بیک اینڈ کو کامیابی سے موصول ہو گئیں۔',
      'urdish': 'Information backend ko successfully receive ho gayi.',
    },
    'submitting': {
      'en': 'Submitting...',
      'ur': 'جمع ہو رہا ہے...',
      'urdish': 'Submit ho raha hai...',
    },
   'notSubmitted': {
      'en': 'Your information will be sent to the LawTalks backend when you submit this form.',
      'ur': 'فارم جمع کروانے پر آپ کی معلومات LawTalks بیک اینڈ کو بھیجی جائیں گی۔',
      'urdish': 'Form submit karne par aap ki information LawTalks backend ko send hogi.',
    },
    'apiError': {
      'en': 'Could not submit your information. Please check your connection and try again.',
      'ur': 'آپ کی معلومات جمع نہیں ہو سکیں۔ اپنا انٹرنیٹ کنکشن چیک کریں اور دوبارہ کوشش کریں۔',
      'urdish': 'Information submit nahi ho saki. Internet connection check karein aur dobara try karein.',
    },
  };

  String _t(String key) => _copy[key]?[_language] ?? _copy[key]?['en'] ?? key;

  String _dateLabel() {
    if (_accidentDate == null) return _t('pickDate');
    return '${_accidentDate!.day.toString().padLeft(2, '0')}/'
        '${_accidentDate!.month.toString().padLeft(2, '0')}/'
        '${_accidentDate!.year}';
  }

  String _timeLabel() {
    if (_accidentTime == null) return _t('pickTime');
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

    Future<void> _submit() async {
    if (_isSubmitting) return;

    setState(() => _submitted = false);

    if (!_formKey.currentState!.validate()) return;

    if (_jurisdiction == null ||
        _role == null ||
        _accidentType == null ||
        _accidentDate == null ||
        _accidentTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_t('completeRequired'))),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final roleLabels = {
      'driver': 'Driver',
      'passenger': 'Passenger',
      'pedestrian': 'Pedestrian',
      'cyclist': 'Cyclist',
      'motorcyclist': 'Motorcyclist',
      'vehicleOwner': 'Vehicle owner',
    };

    final accidentLabels = {
      'collision': 'Vehicle collision',
      'hitRun': 'Hit and run',
      'pedestrianAccident': 'Pedestrian accident',
      'motorcycleAccident': 'Motorcycle accident',
      'other': 'Other',
    };

    final incidentData = {
      'jurisdiction': _jurisdiction == 'Islamabad'
          ? 'Islamabad Capital Territory'
          : 'Punjab',

      'location': _location.text.trim(),

      'incident_date':
          _accidentDate!.toIso8601String().split('T').first,

      'incident_time':
          '${_accidentTime!.hour.toString().padLeft(2, '0')}:'
          '${_accidentTime!.minute.toString().padLeft(2, '0')}',

      'role': _role == 'other'
          ? (_otherRole.text.trim().isEmpty
              ? 'Other'
              : 'Other: ${_otherRole.text.trim()}')
          : roleLabels[_role] ?? _role,

      'other_role': _role == 'other'
          ? _otherRole.text.trim()
          : null,

      'accident_type': accidentLabels[_accidentType] ?? _accidentType,

      'description': _description.text.trim(),

      'injured': _hasInjuries,
      'injury_details':
          _hasInjuries ? _injuryDetails.text.trim() : null,

      'fatality': _hasDeath,
      'property_damage': _propertyDamage,

      'police_contacted': _policeContacted,
      'fir_registered': _firRegistered,
      'fir_details':
          _firRegistered ? _policeDetails.text.trim() : null,

      'hospital_visited': _hospitalVisited,
      'hospital_details':
          _hospitalVisited ? _hospitalDetails.text.trim() : null,

      'responsibility_disputed': _responsibilityDisputed,
      'immediate_danger': _immediateDanger,
      'medical_help_needed': _medicalHelpNeeded,

      'language': _language,
    };

    try {
      debugPrint('LawTalks API URL: $_apiBaseUrl');
      final response = await http
          .post(
            Uri.parse('$_apiBaseUrl/api/incidents'),
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode(incidentData),
          )
          .timeout(const Duration(seconds: 30));
          debugPrint('API response: ${response.statusCode}');
            debugPrint('API body: ${response.body}');

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() => _submitted = true);

        showDialog<void>(
          context: context,
          builder: (dialogContext) => Directionality(
            textDirection:
                _language == 'ur' ? TextDirection.rtl : TextDirection.ltr,
            child: AlertDialog(
              backgroundColor: navy,
              title: Text(_t('captured')),
              content: Text(_t('capturedBody')),
              actions: [
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(_t('continue')),
                ),
              ],
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_t('apiError'))),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_t('apiError'))),
      );

      debugPrint('LawTalks API submission error: $e');
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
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
            child: Text(number, style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 15)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontFamily: 'cursive', color: ivory, fontSize: 23, fontWeight: FontWeight.w700)),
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
                child: Text(_t(option), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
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
        title: Text(_t(title), style: const TextStyle(color: ivory, fontSize: 14, fontWeight: FontWeight.w600)),
        subtitle: Text(_t(subtitle), style: const TextStyle(color: muted, fontSize: 11)),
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
      textDirection: _language == 'ur' ? TextDirection.rtl : TextDirection.ltr,
      style: const TextStyle(color: ivory, fontSize: 14),
      decoration: InputDecoration(
        labelText: _t(label),
        hintText: hint == null ? null : _t(hint),
      ),
    );
  }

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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760;
    final contentWidth = width < 900 ? width : 820.0;
    final rtl = _language == 'ur';

    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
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
              padding: const EdgeInsetsDirectional.only(end: 14),
              child: TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded, size: 19),
                label: Text(_t('home'), style: const TextStyle(fontSize: 14)),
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
                          Text(_t('step'), style: const TextStyle(color: peach, fontSize: 11, letterSpacing: 1.7, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 12),
                          Text(_t('introTitle'), style: const TextStyle(fontFamily: 'cursive', color: ivory, fontSize: 34, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Text(_t('introBody'), style: const TextStyle(color: muted, fontSize: 14, height: 1.6)),
                          const SizedBox(height: 20),
                          _choiceGroup(
                            label: _t('language'),
                            options: const ['en', 'ur', 'urdish'],
                            value: _language,
                            onChanged: (v) => setState(() {
                              if (v != null) _language = v;
                            }),
                          ),
                        ],
                      ),
                    ),

                    _sectionTitle('01', _t('s1'), _t('s1sub')),
                    DropdownButtonFormField<String>(
                      initialValue: _jurisdiction,
                      decoration: InputDecoration(labelText: _t('jurisdiction')),
                      items: [
                        DropdownMenuItem(value: 'Punjab', child: Text(_t('punjab'))),
                        DropdownMenuItem(value: 'Islamabad', child: Text(_t('islamabad'))),
                      ],
                      onChanged: (value) => setState(() => _jurisdiction = value),
                    ),
                    const SizedBox(height: 14),
                    _textField(
                      _location, 'location', hint: 'locationHint',
                      validator: (v) => v == null || v.trim().isEmpty ? _t('locationError') : null,
                    ),

                    _sectionTitle('02', _t('s2'), _t('s2sub')),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _pickDate,
                          icon: const Icon(Icons.calendar_month_rounded),
                          label: Text(_dateLabel()),
                          style: OutlinedButton.styleFrom(foregroundColor: ivory, side: const BorderSide(color: border), minimumSize: const Size(210, 52), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
                        ),
                        OutlinedButton.icon(
                          onPressed: _pickTime,
                          icon: const Icon(Icons.schedule_rounded),
                          label: Text(_timeLabel()),
                          style: OutlinedButton.styleFrom(foregroundColor: ivory, side: const BorderSide(color: border), minimumSize: const Size(210, 52), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
                        ),
                      ],
                    ),

                    _sectionTitle('03', _t('s3'), _t('s3sub')),
                    _choiceGroup(
                      label: _t('role'),
                      options: const ['driver', 'passenger', 'pedestrian', 'cyclist', 'motorcyclist', 'vehicleOwner', 'other'],
                      value: _role,
                      onChanged: (v) => setState(() => _role = v),
                    ),
                    if (_role == 'other') ...[
                      const SizedBox(height: 13),
                      _textField(_otherRole, 'otherRole'),
                    ],
                    const SizedBox(height: 20),
                    _choiceGroup(
                      label: _t('accidentType'),
                      options: const ['collision', 'hitRun', 'pedestrianAccident', 'motorcycleAccident', 'other'],
                      value: _accidentType,
                      onChanged: (v) => setState(() => _accidentType = v),
                    ),

                    _sectionTitle('04', _t('s4'), _t('s4sub')),
                    _textField(
                      _description, 'description', hint: 'descriptionHint', maxLines: 5,
                      validator: (v) => v == null || v.trim().length < 15 ? _t('descriptionError') : null,
                    ),

                    _sectionTitle('05', _t('s5'), _t('s5sub')),
                    _toggleTile(title: 'injured', subtitle: 'injuredSub', value: _hasInjuries, onChanged: (v) => setState(() => _hasInjuries = v)),
                    if (_hasInjuries) ...[
                      const SizedBox(height: 8),
                      _textField(_injuryDetails, 'injuryDetails', hint: 'injuryHint', maxLines: 3),
                      const SizedBox(height: 12),
                    ],
                    _toggleTile(title: 'fatality', subtitle: 'fatalitySub', value: _hasDeath, onChanged: (v) => setState(() => _hasDeath = v)),
                    _toggleTile(title: 'damage', subtitle: 'damageSub', value: _propertyDamage, onChanged: (v) => setState(() => _propertyDamage = v)),

                    _sectionTitle('06', _t('s6'), _t('s6sub')),
                    _toggleTile(title: 'police', subtitle: 'policeSub', value: _policeContacted, onChanged: (v) => setState(() => _policeContacted = v)),
                    if (_policeContacted) ...[
                      _toggleTile(title: 'fir', subtitle: 'firSub', value: _firRegistered, onChanged: (v) => setState(() => _firRegistered = v)),
                      if (_firRegistered) ...[
                        const SizedBox(height: 8),
                        _textField(_policeDetails, 'firDetails', hint: 'firHint'),
                        const SizedBox(height: 12),
                      ],
                    ],
                    _toggleTile(title: 'hospital', subtitle: 'hospitalSub', value: _hospitalVisited, onChanged: (v) => setState(() => _hospitalVisited = v)),
                    if (_hospitalVisited) ...[
                      const SizedBox(height: 8),
                      _textField(_hospitalDetails, 'hospitalDetails', maxLines: 2),
                      const SizedBox(height: 12),
                    ],

                    _sectionTitle('07', _t('s7'), _t('s7sub')),
                    _toggleTile(title: 'disputed', subtitle: 'disputedSub', value: _responsibilityDisputed, onChanged: (v) => setState(() => _responsibilityDisputed = v)),
                    _toggleTile(title: 'danger', subtitle: 'dangerSub', value: _immediateDanger, onChanged: (v) => setState(() => _immediateDanger = v)),
                    _toggleTile(title: 'medicalHelp', subtitle: 'medicalHelpSub', value: _medicalHelpNeeded, onChanged: (v) => setState(() => _medicalHelpNeeded = v)),

                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: const Color(0xFF241F25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF795A51)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline_rounded, color: peach, size: 22),
                          const SizedBox(width: 12),
                          Expanded(child: Text(_t('emergency'), style: const TextStyle(color: ivory, fontSize: 12, height: 1.6))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                       onPressed: _isSubmitting ? null : _submit,
                       icon: _isSubmitting
                        ? const SizedBox(
                         width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: ink,
                          ),
                        )
                          : const Icon(Icons.arrow_forward_rounded, size: 21),
                        label: Text(_isSubmitting ? _t('submitting') : _t('review')),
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
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(_t('validated'), style: const TextStyle(color: peach)),
                      ),
                    const SizedBox(height: 14),
                    Center(
                      child: Text(_t('notSubmitted'), textAlign: TextAlign.center, style: const TextStyle(color: muted, fontSize: 11)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> _messages = [];

  String? _sessionId;
  bool _isSending = false;

  String get _apiBaseUrl {
    final uri = Uri.base;

    if (uri.host.contains('-8080.app.github.dev')) {
      final backendHost = uri.host.replaceFirst(
        '-8080.app.github.dev',
        '-8000.app.github.dev',
      );
      return '${uri.scheme}://$backendHost';
    }

    return '${uri.scheme}://${uri.host}:8000';
  }
void _openQuestionnaire() {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => const IncidentAssessmentPage(),
    ),
  );
}
bool _requestsIncidentReport(String message) {
  final text = message.toLowerCase();

  const keywords = [
    'report an accident',
    'report accident',
    'report my accident',
    'submit an incident',
    'submit incident',
    'submit accident',
    'file an incident',
    'file a report',
    'incident report',
    'accident report',
    'want to report',
    'need to report',
  ];

  return keywords.any(text.contains);
}
  Future<void> _sendMessage() async {
    final message = _messageController.text.trim();

    if (message.isEmpty || _isSending) return;

    setState(() {
      _messages.add({'role': 'user', 'text': message});
      _isSending = true;
    });

    _messageController.clear();
    _scrollToBottom();

    try {
      
  debugPrint('CHAT API URL: $_apiBaseUrl/api/chat');

  final response = await http.post(
        Uri.parse('$_apiBaseUrl/api/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': message,
          if (_sessionId != null) 'session_id': _sessionId,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (!mounted) return;
        debugPrint('QUESTIONNAIRE FLAG: ${_requestsIncidentReport(message)}');

                setState(() {
          _sessionId = data['session_id'];
          _messages.add({
            'role': 'assistant',
            'text': data['reply'] ?? 'No response received.',
            'show_questionnaire':
                _requestsIncidentReport(message) ? 'true' : 'false',
          });
        });
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _messages.add({
          'role': 'assistant',
          'text':
              'LawTalks is temporarily unavailable. Please check your connection and try again.',
        });
      });
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
        _scrollToBottom();
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: ivory,
        title: const Text('Ask LawTalks'),
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            color: peach,
                            size: 42,
                          ),
                          SizedBox(height: 18),
                          Text(
                            'How can LawTalks help you?',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: ivory,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Ask about road accident procedures, FIRs, '
                            'or general information for Punjab and Islamabad.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: muted,
                              fontSize: 13,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(18),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final isUser = message['role'] == 'user';
final showQuestionnaire =
    message['role'] == 'assistant' &&
    message['show_questionnaire'] == 'true';
                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 520),
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: isUser ? navy : navyCard,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: border),
                          ),
                          child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SelectableText(
      message['text'] ?? '',
      style: const TextStyle(
        color: ivory,
        fontSize: 14,
        height: 1.6,
      ),
    ),
    if (showQuestionnaire) ...[
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: _openQuestionnaire,
        icon: const Icon(Icons.assignment_outlined),
        label: const Text('Open Incident Questionnaire'),
      ),
    ],
  ],
),
                          ),
                        
                      );
                    },
                  ),
          ),
          if (_isSending)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: peach,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'LawTalks is responding...',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 18),
            decoration: const BoxDecoration(
              color: navy,
              border: Border(top: BorderSide(color: border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    enabled: !_isSending,
                    style: const TextStyle(color: ivory),
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Ask a question...',
                      hintStyle: const TextStyle(color: muted),
                      filled: true,
                      fillColor: ink,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: peach),
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  onPressed: _isSending ? null : _sendMessage,
                  icon: const Icon(Icons.send_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: peach,
                    foregroundColor: ink,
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

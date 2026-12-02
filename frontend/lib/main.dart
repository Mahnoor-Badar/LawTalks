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
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
                _HeroSection(compact: compact),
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
  const _HeroSection({required this.compact});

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
          // A controlled dark overlay keeps the left-side copy readable.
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
                    _Header(compact: compact),
                    const Spacer(),
                    SizedBox(
                      width: compact ? 420 : 520,
                      child: const _HeroCopy(),
                    ),
                    const Spacer(),
                    const Text(
                      'PUNJAB  /  ISLAMABAD CAPITAL TERRITORY',
                      style: TextStyle(
                        color: Color(0xFFD4D8DF),
                        fontSize: 8,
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
  const _Header({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.balance_rounded, color: peach, size: 21),
        const SizedBox(width: 9),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LawTalks',
              style: TextStyle(
                color: ivory,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            Text(
              'SARAK OR QANOON',
              style: TextStyle(
                color: peach,
                fontSize: 7,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (!compact) ...[
          _HeaderLink('Features', onTap: () {}),
          const SizedBox(width: 25),
          _HeaderLink('How it works', onTap: () {}),
          const SizedBox(width: 25),
          _HeaderLink('Contact', onTap: () {}),
          const SizedBox(width: 28),
        ],
        FilledButton(
          onPressed: () {},
          style: FilledButton.styleFrom(
            backgroundColor: peach,
            foregroundColor: ink,
            minimumSize: Size.zero,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            shape: const StadiumBorder(),
            textStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          child: const Text('Get started'),
        ),
      ],
    );
  }
}

class _HeaderLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _HeaderLink(this.label, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFFE1E5EB), fontSize: 10),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'YOUR LEGAL COMPANION',
          style: TextStyle(
            color: peach,
            fontSize: 9,
            letterSpacing: 2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 17),
        const Text(
          'Know the law, on\nevery road you\ntake.',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 46,
            height: 1.04,
            letterSpacing: -1.15,
            fontWeight: FontWeight.w700,
            color: ivory,
          ),
        ),
        const SizedBox(height: 17),
        const SizedBox(
          width: 390,
          child: Text(
            'Clear, source-based legal guidance after a road accident. Understand your rights and what to do next.',
            style: TextStyle(color: Color(0xFFD1D7E0), fontSize: 12, height: 1.7),
          ),
        ),
        const SizedBox(height: 23),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: peach,
                foregroundColor: ink,
                padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 13),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
              ),
              child: const Text('Start incident assessment'),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: ivory,
                side: const BorderSide(color: Color(0xFF9AA7B8)),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 10),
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
      padding: EdgeInsets.fromLTRB(compact ? 22 : 58, 38, compact ? 22 : 58, 27),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1124),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Legal clarity, made simple.',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 27,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  color: ivory,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Four focused steps from incident details to a clear case brief.',
                style: TextStyle(color: muted, fontSize: 11),
              ),
              const SizedBox(height: 23),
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
    _Feature(
      Icons.assignment_outlined,
      'Smart incident intake',
      'A guided assessment gathers the accident details needed for legal research.',
    ),
    _Feature(
      Icons.travel_explore_rounded,
      'AI legal research',
      'A single research agent checks potentially relevant laws for your jurisdiction.',
    ),
    _Feature(
      Icons.fact_check_outlined,
      'Source-verified guidance',
      'Understand relevant provisions, practical next steps, and official references.',
    ),
    _Feature(
      Icons.picture_as_pdf_outlined,
      'Downloadable case brief',
      'Create a concise, lawyer-shareable PDF of your incident and research.',
    ),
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
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: navyCard,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFF3B5270)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(feature.icon, color: peach, size: 18),
          const SizedBox(height: 13),
          Text(
            feature.title,
            style: const TextStyle(
              color: ivory,
              fontFamily: 'Georgia',
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            feature.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFFC4CEDB), fontSize: 9, height: 1.5),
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
          height: 148,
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
        const SizedBox(height: 9),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () => _goTo(_page - 1),
              icon: const Icon(Icons.chevron_left_rounded),
              color: ivory,
              visualDensity: VisualDensity.compact,
              tooltip: 'Previous slide',
            ),
            ...List.generate(_features.length, (index) {
              final active = index == _page;
              return GestureDetector(
                onTap: () => _goTo(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: active ? peach : const Color(0xFF71839A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }),
            IconButton(
              onPressed: () => _goTo(_page + 1),
              icon: const Icon(Icons.chevron_right_rounded),
              color: ivory,
              visualDensity: VisualDensity.compact,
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

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Text(
        'LawTalks provides general legal information, not legal representation or emergency services. In an emergency, contact local emergency services.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color(0xFF8290A2), fontSize: 9, height: 1.5),
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Premium Dark Animated Splash Screen — SkillScope
///
/// Design language:
/// - Deep navy background (#060D1F)
/// - Glowing indigo/cyan gradient palette
/// - Constellation particle field
/// - Glassmorphic logo card with animated glow
/// - Sora-style bold wordmark with gradient shimmer
/// - Expanding ring ripples + progress bar
class VibrantSplashScreen extends StatefulWidget {
  final VoidCallback onSplashComplete;
  final Duration animationDuration;

  const VibrantSplashScreen({
    Key? key,
    required this.onSplashComplete,
    this.animationDuration = const Duration(milliseconds: 3200),
  }) : super(key: key);

  @override
  State<VibrantSplashScreen> createState() => _VibrantSplashScreenState();
}

class _VibrantSplashScreenState extends State<VibrantSplashScreen>
    with TickerProviderStateMixin {
  // Core controllers
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _progressController;
  late AnimationController _pulseController;
  late AnimationController _ringController;
  late AnimationController _starController;

  // Logo animations
  late Animation<double> _logoScale;
  late Animation<double> _logoRotate;
  late Animation<double> _logoOpacity;

  // Text animations
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  // Glow pulse
  late Animation<double> _glowPulse;

  // Stars
  late List<_Star> _stars;
  final _random = math.Random();

  @override
  void initState() {
    super.initState();
    _generateStars();
    _initControllers();
    _initAnimations();
    _startSequence();
  }

  void _generateStars() {
    _stars = List.generate(60, (i) => _Star(random: _random));
  }

  void _initControllers() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _textController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _progressController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat(reverse: true);
    _ringController = AnimationController(
      duration: const Duration(milliseconds: 2800),
      vsync: this,
    )..repeat();
    _starController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
  }

  void _initAnimations() {
    // Logo: elastic scale-in with slight rotation
    _logoScale = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoRotate = Tween<double>(
      begin: -0.3,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.easeOut));
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    // Text: fade + slide up
    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    // Glow pulse
    _glowPulse = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _startSequence() {
    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _textController.forward();
    });
    _progressController.forward().then((_) {
      if (mounted) widget.onSplashComplete();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    _pulseController.dispose();
    _ringController.dispose();
    _starController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF060D1F),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Particle star field
          AnimatedBuilder(
            animation: _starController,
            builder: (_, __) => CustomPaint(
              painter: _StarFieldPainter(
                stars: _stars,
                progress: _starController.value,
              ),
              size: size,
            ),
          ),

          // 2. Ambient radial glow behind logo
          AnimatedBuilder(
            animation: _glowPulse,
            builder: (_, __) => Center(
              child: Container(
                width: size.width * 0.85,
                height: size.width * 0.85,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(
                        0xFF6366F1,
                      ).withOpacity(0.13 * _glowPulse.value),
                      const Color(
                        0xFF06B6D4,
                      ).withOpacity(0.06 * _glowPulse.value),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // 3. Expanding ring ripples
          AnimatedBuilder(
            animation: _ringController,
            builder: (_, __) => Stack(
              alignment: Alignment.center,
              children: [
                _buildRing(size, _ringController.value, 0.0, 160),
                _buildRing(size, _ringController.value, 0.33, 260),
                _buildRing(size, _ringController.value, 0.66, 380),
              ],
            ),
          ),

          // 4. Main content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo card
                AnimatedBuilder(
                  animation: _logoController,
                  builder: (_, child) => FadeTransition(
                    opacity: _logoOpacity,
                    child: Transform.rotate(
                      angle: _logoRotate.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: child,
                      ),
                    ),
                  ),
                  child: _buildLogoCard(),
                ),

                const SizedBox(height: 40),

                // App name + tagline
                FadeTransition(
                  opacity: _textOpacity,
                  child: SlideTransition(
                    position: _textSlide,
                    child: _buildTextBlock(context),
                  ),
                ),
              ],
            ),
          ),

          // 5. Bottom progress
          Positioned(
            bottom: 52,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _textOpacity,
              child: _buildProgress(context),
            ),
          ),
        ],
      ),
    );
  }

  /// Expanding ring at staggered phase offsets
  Widget _buildRing(
    Size size,
    double t,
    double phaseOffset,
    double maxDiameter,
  ) {
    final phase = ((t + phaseOffset) % 1.0);
    final scale = phase;
    final opacity = (1.0 - phase) * 0.5;

    return Center(
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: maxDiameter * scale,
          height: maxDiameter * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF6366F1), width: 0.8),
          ),
        ),
      ),
    );
  }

  /// Glassmorphic logo card
  Widget _buildLogoCard() {
    return AnimatedBuilder(
      animation: _glowPulse,
      builder: (_, child) => Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F1428), Color(0xFF1E0F3C)],
          ),
          border: Border.all(
            color: const Color(
              0xFF6366F1,
            ).withOpacity(0.3 + 0.1 * _glowPulse.value),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(
                0xFF6366F1,
              ).withOpacity(0.25 * _glowPulse.value),
              blurRadius: 40,
              spreadRadius: 8,
            ),
            BoxShadow(
              color: const Color(
                0xFF06B6D4,
              ).withOpacity(0.10 * _glowPulse.value),
              blurRadius: 60,
              spreadRadius: 4,
            ),
          ],
        ),
        child: child,
      ),
      child: Center(child: _buildLogoIcon()),
    );
  }

  /// SVG-equivalent logo icon drawn with CustomPaint
  Widget _buildLogoIcon() {
    return CustomPaint(size: const Size(72, 72), painter: _LogoPainter());
  }

  /// App name with gradient + tagline
  Widget _buildTextBlock(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFA5B4FC), Color(0xFF67E8F9), Color(0xFFE0F2FE)],
            stops: [0.0, 0.55, 1.0],
          ).createShader(bounds),
          child: Text(
            'SkillScope',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 44,
              letterSpacing: -1.5,
              height: 1,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'ELEVATE YOUR PROFESSIONAL PRESENCE',
          style: TextStyle(
            color: const Color(0xFF94A3F0).withOpacity(0.6),
            fontSize: 10.5,
            fontWeight: FontWeight.w300,
            letterSpacing: 3.0,
          ),
        ),
      ],
    );
  }

  /// Slim progress bar + dot indicators
  Widget _buildProgress(BuildContext context) {
    return Column(
      children: [
        // Progress bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 110),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: AnimatedBuilder(
              animation: _progressController,
              builder: (_, __) => LinearProgressIndicator(
                value: _progressController.value,
                minHeight: 2,
                backgroundColor: Colors.white.withOpacity(0.06),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color.lerp(
                    const Color(0xFF6366F1),
                    const Color(0xFF06B6D4),
                    _progressController.value,
                  )!,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Step dots
        AnimatedBuilder(
          animation: _progressController,
          builder: (_, __) {
            final step = (_progressController.value * 4).floor().clamp(0, 3);
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final active = i <= step;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: active
                        ? const Color(0xFF818CF8)
                        : Colors.white.withOpacity(0.12),
                    boxShadow: active
                        ? [
                            BoxShadow(
                              color: const Color(0xFF6366F1).withOpacity(0.7),
                              blurRadius: 8,
                            ),
                          ]
                        : null,
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Logo Painter — draws the S + network nodes + arrow
// ---------------------------------------------------------------------------

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Gradient for S stroke
    final sGrad = Paint()
      ..shader = LinearGradient(
        colors: [const Color(0xFF60A5FA), const Color(0xFF818CF8)],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round;

    // S-curve path
    final path = Path();
    path.moveTo(w * 0.65, h * 0.16);
    path.cubicTo(w * 0.65, h * 0.16, w * 0.25, h * 0.16, w * 0.25, h * 0.35);
    path.cubicTo(w * 0.25, h * 0.54, w * 0.72, h * 0.46, w * 0.72, h * 0.65);
    path.cubicTo(w * 0.72, h * 0.84, w * 0.30, h * 0.84, w * 0.30, h * 0.84);
    canvas.drawPath(path, sGrad);

    // Arrow diagonal
    final arrowGrad = Paint()
      ..shader = LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: [const Color(0xFF818CF8), const Color(0xFF67E8F9)],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.22, h * 0.82),
      Offset(w * 0.78, h * 0.18),
      arrowGrad,
    );

    // Arrowhead
    final arrowHead = Path();
    arrowHead.moveTo(w * 0.56, h * 0.18);
    arrowHead.lineTo(w * 0.78, h * 0.18);
    arrowHead.lineTo(w * 0.78, h * 0.40);
    canvas.drawPath(arrowHead, arrowGrad..style = PaintingStyle.stroke);

    // Network nodes
    final nodePaint = Paint()..style = PaintingStyle.fill;
    final nodes = [
      [w * 0.25, h * 0.35, 3.5, const Color(0xFF818CF8), 0.85],
      [w * 0.72, h * 0.65, 3.5, const Color(0xFF818CF8), 0.85],
      [w * 0.50, h * 0.50, 2.5, const Color(0xFF60A5FA), 0.60],
      [w * 0.38, h * 0.28, 2.0, const Color(0xFF60A5FA), 0.50],
      [w * 0.62, h * 0.72, 2.0, const Color(0xFF60A5FA), 0.50],
    ];

    final linePaint = Paint()
      ..color = const Color(0xFF818CF8).withOpacity(0.35)
      ..strokeWidth = 0.7;

    // Draw connector lines first
    canvas.drawLine(
      Offset(w * 0.25, h * 0.35),
      Offset(w * 0.50, h * 0.50),
      linePaint,
    );
    canvas.drawLine(
      Offset(w * 0.50, h * 0.50),
      Offset(w * 0.72, h * 0.65),
      linePaint,
    );
    canvas.drawLine(
      Offset(w * 0.38, h * 0.28),
      Offset(w * 0.50, h * 0.50),
      linePaint,
    );
    canvas.drawLine(
      Offset(w * 0.62, h * 0.72),
      Offset(w * 0.50, h * 0.50),
      linePaint,
    );

    // Draw nodes
    for (final n in nodes) {
      nodePaint.color = (n[3] as Color).withOpacity(n[4] as double);
      canvas.drawCircle(
        Offset(n[0] as double, n[1] as double),
        n[2] as double,
        nodePaint,
      );
    }
  }

  @override
  bool shouldRepaint(_LogoPainter old) => false;
}

// ---------------------------------------------------------------------------
// Star particle
// ---------------------------------------------------------------------------

class _Star {
  final double x;
  final double y;
  final double radius;
  final double speed;
  final double phase;

  _Star({required math.Random random})
    : x = random.nextDouble(),
      y = random.nextDouble(),
      radius = random.nextDouble() * 1.3 + 0.2,
      speed = random.nextDouble() * 0.6 + 0.2,
      phase = random.nextDouble() * math.pi * 2;
}

class _StarFieldPainter extends CustomPainter {
  final List<_Star> stars;
  final double progress;

  _StarFieldPainter({required this.stars, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final s in stars) {
      final alpha =
          0.10 + 0.35 * math.sin(progress * math.pi * 2 * s.speed + s.phase);
      paint.color = const Color(0xFF94A3FF).withOpacity(alpha.clamp(0.0, 1.0));
      canvas.drawCircle(
        Offset(s.x * size.width, s.y * size.height),
        s.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_StarFieldPainter old) => old.progress != progress;
}

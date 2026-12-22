import 'dart:async';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _spinController;
  late final AnimationController _entranceController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..forward();

    _scaleAnim = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutBack,
    );
    _fadeAnim = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeIn,
    );

    _navTimer = Timer(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (_, __, ___) => const MainShell(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _spinController.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF43A0D8),
                  Color(0xFF9DD5F2),
                  Color(0xFFEDF8FC),
                  GolestanColors.primaryGreen,
                  GolestanColors.deepEmerald,
                ],
                stops: [0.0, 0.34, 0.56, 0.72, 1.0],
              ),
            ),
          ),
          const Positioned.fill(
            child: CustomPaint(
              painter: IslamicPatternPainter(
                color: GolestanColors.primaryGreen,
                opacity: 0.055,
                spacing: 46,
              ),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: _SplashWavePainter(),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),
                FadeTransition(
                  opacity: _fadeAnim,
                  child: ScaleTransition(
                    scale: _scaleAnim,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 28),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 22,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.86),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: GolestanColors.gold.withValues(alpha: 0.75),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: GolestanColors.darkGreen.withValues(
                              alpha: 0.18,
                            ),
                            blurRadius: 28,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  GolestanColors.lightGreen,
                                  GolestanColors.deepEmerald,
                                ],
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                              ),
                              border: Border.all(
                                color: GolestanColors.warmGold,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: GolestanColors.primaryGreen.withValues(
                                    alpha: 0.3,
                                  ),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.mosque_rounded,
                              color: GolestanColors.warmGold,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            MockData.appTitle,
                            style: GolestanFonts.display(
                              fontSize: 34,
                              color: GolestanColors.darkGreen,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            MockData.appSubtitle,
                            style: GolestanFonts.naskh(
                              fontSize: 19,
                              color: GolestanColors.primaryGreen,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: GolestanColors.mintSurface,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: GolestanColors.gold.withValues(
                                  alpha: 0.35,
                                ),
                              ),
                            ),
                            child: Text(
                              MockData.slogan,
                              style: GolestanFonts.calligraphy(
                                fontSize: 15,
                                color: GolestanColors.darkGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 3),
                RotationTransition(
                  turns: _spinController,
                  child: const Icon(
                    Icons.autorenew_rounded,
                    color: GolestanColors.warmGold,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'در حال بارگذاری ...',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final greenPath = Path()
      ..moveTo(0, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.54,
        size.width * 0.58,
        size.height * 0.66,
      )
      ..quadraticBezierTo(
        size.width * 0.82,
        size.height * 0.74,
        size.width,
        size.height * 0.67,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final greenPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [GolestanColors.lightGreen, GolestanColors.deepEmerald],
      ).createShader(
        Rect.fromLTWH(0, size.height * 0.54, size.width, size.height * 0.46),
      );

    canvas.drawPath(greenPath, greenPaint);

    final goldStroke = Paint()
      ..color = GolestanColors.warmGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2;

    final waveLine = Path()
      ..moveTo(0, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.54,
        size.width * 0.58,
        size.height * 0.66,
      )
      ..quadraticBezierTo(
        size.width * 0.82,
        size.height * 0.74,
        size.width,
        size.height * 0.67,
      );

    canvas.drawPath(waveLine, goldStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

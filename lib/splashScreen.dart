import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'COMSATS University',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}

// ─── Splash Screen ────────────────────────────────────────────────────────────

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF003559),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 3),

              // ── University Logo ──────────────────────────────────────────
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.35),
                        blurRadius: 10.3,
                        spreadRadius: 12,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(

                      'assets/images/COMSATS_new_logo.jpg',
                      fit: BoxFit.cover,
                      // Fallback placeholder when asset is not available
                      errorBuilder: (context, error, stackTrace) {
                        return _LogoPlaceholder();
                      },
                    ),
                  ),
                ),
              ),

              const Spacer(flex: 2),

              // ── University Name ──────────────────────────────────────────
              const Text(
                'Comsats University\nIslamabad',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.22,
                ),
              ),

              const SizedBox(height: 40),

              // ── Progress Dot Indicator ───────────────────────────────────
              const _ProgressDotIndicator(),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Logo Placeholder (shown when asset not found) ────────────────────────────

class _LogoPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        color: const Color(0xFF1A4A6E),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circular arc decoration mimicking the logo
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.8),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.school_rounded,
                color: Colors.white,
                size: 54,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'COMSATS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Progress Dot Indicator ───────────────────────────────────────────────────

class _ProgressDotIndicator extends StatelessWidget {
  const _ProgressDotIndicator();

  static const Color kCyan = Color(0xFF5CE1E6);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Dot 1 — smallest
        _Dot(size: 8, color: kCyan),
        const SizedBox(width: 4),

        // Dot 2 — medium
        _Dot(size: 12, color: kCyan),
        const SizedBox(width: 4),

        // Dot 3 — medium-large
        _Dot(size: 15, color: kCyan),
        const SizedBox(width: 4),

        // Dot 4 — largest circle (filled, no border radius override)
        _Dot(size: 17, color: kCyan, isCircle: true),
        const SizedBox(width: 10),

        // Progress bar
        Expanded(
          child: Container(
            height: 12,
            decoration: BoxDecoration(
              color: kCyan,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 4,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Single Dot Widget ────────────────────────────────────────────────────────

class _Dot extends StatelessWidget {
  final double size;
  final Color color;
  final bool isCircle;

  const _Dot({
    required this.size,
    required this.color,
    this.isCircle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle ? null : BorderRadius.circular(size / 2),
      ),
    );
  }
}
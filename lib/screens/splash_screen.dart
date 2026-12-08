import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // One-time entrance animation (staggered)
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..forward();

  // Gentle breathing animation for the logo
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _entrance.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Animation<double> _step(double begin, double end) {
    return CurvedAnimation(
      parent: _entrance,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );
  }

  Widget _reveal({
    required Animation<double> animation,
    required Widget child,
    double dy = 26,
  }) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - animation.value) * dy),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.navy,
                Color.lerp(AppColors.navy, AppColors.teal, 0.6)!,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Decorative circles (same language as the Home header)
              Positioned(
                top: -80,
                right: -70,
                child: _circle(240, Colors.white.withAlpha(18)),
              ),
              Positioned(
                bottom: -100,
                left: -70,
                child: _circle(270, AppColors.orange.withAlpha(45)),
              ),
              Positioned(
                top: 190,
                left: -40,
                child: _circle(90, Colors.white.withAlpha(14)),
              ),

              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // Logo
                      _reveal(
                        animation: _step(0.0, 0.5),
                        child: AnimatedBuilder(
                          animation: _pulse,
                          builder: (context, child) {
                            final t = Curves.easeInOut.transform(_pulse.value);
                            return Transform.scale(
                              scale: 1.0 + (t * 0.06),
                              child: child,
                            );
                          },
                          child: Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              color: AppColors.orange,
                              borderRadius: BorderRadius.circular(34),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.orange.withAlpha(110),
                                  blurRadius: 36,
                                  offset: const Offset(0, 14),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.travel_explore_rounded,
                              size: 58,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 34),

                      // Title
                      _reveal(
                        animation: _step(0.2, 0.65),
                        child: const Text(
                          'Wanderly',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      _reveal(
                        animation: _step(0.3, 0.75),
                        child: Text(
                          'DISCOVER THE WORLD',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.orange.withAlpha(240),
                            letterSpacing: 3,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      _reveal(
                        animation: _step(0.4, 0.85),
                        child: Text(
                          'Explore beautiful places, create memories\nand start your journey.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.7,
                            color: Colors.white.withAlpha(215),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Feature chips
                      _reveal(
                        animation: _step(0.5, 0.95),
                        child: const Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            _FeatureChip(
                              icon: Icons.beach_access_rounded,
                              label: 'Beaches',
                            ),
                            _FeatureChip(
                              icon: Icons.park_rounded,
                              label: 'Nature',
                            ),
                            _FeatureChip(
                              icon: Icons.location_city_rounded,
                              label: 'Cities',
                            ),
                          ],
                        ),
                      ),

                      const Spacer(flex: 4),

                      // Button
                      _reveal(
                        animation: _step(0.6, 1.0),
                        child: SizedBox(
                          width: double.infinity,
                          height: 58,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/home',
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.navy,
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Get Started',
                                  style: TextStyle(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    color: AppColors.orange,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      _reveal(
                        animation: _step(0.7, 1.0),
                        dy: 12,
                        child: Text(
                          'YOUR JOURNEY STARTS HERE',
                          style: TextStyle(
                            fontSize: 10.5,
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withAlpha(140),
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(32),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(60)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
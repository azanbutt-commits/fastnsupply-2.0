import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Kinetic Elements
          Positioned(
            top: -100,
            right: -100,
            child: FadeInDown(
              duration: const Duration(seconds: 2),
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: -150,
            child: FadeInUp(
              duration: const Duration(seconds: 2),
              child: Container(
                width: 500,
                height: 500,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Header
                          FadeInDown(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const AppLogo(size: 24),
                                Text(
                                  'v4.2 Kinetic'.toUpperCase(),
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.onSurfaceVariant.withOpacity(0.6),
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 48),
                          
                          // Main Visual
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                FadeIn(
                                  duration: const Duration(milliseconds: 1500),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // Map Image Layer (Abstract representation)
                                      Transform.rotate(
                                        angle: 0.1,
                                        child: Container(
                                          width: 200,
                                          height: 200,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(24),
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                'https://lh3.googleusercontent.com/aida-public/AB6AXuBJ27QkqvHclxYPLky75moZkxR__z_yb6WMY3taSbOLrhaMvYUaTPG5yOuReuftiCFowPzSsE914IyWxquZ68YNFNjH_KfSXla_DOBW6HiwXDUsZVT57FcyEy0Ny1QEcZSanphydGm03JDRIxdPEEB0kQ26bAz6D4mCNnD6a5ZcdCzcLmObX_QhMZvRF1UryQsoyymNrTgn_JS2wkdU_bmY9XyFg09rlCdpzfMnps5pJuoVf-cx7TXiJ9fTOejS7nvdBYxpV5qXZwUf',
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(0.2),
                                                blurRadius: 30,
                                                offset: const Offset(0, 15),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      // Glass Panel with Icon
                                      FadeInUp(
                                        delay: const Duration(milliseconds: 500),
                                        child: Transform.rotate(
                                          angle: -0.05,
                                          child: GlassPanel(
                                            borderRadius: BorderRadius.circular(24),
                                            child: Container(
                                              padding: const EdgeInsets.all(32),
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Icon(
                                                    LucideIcons.truck,
                                                    size: 60,
                                                    color: AppColors.primary,
                                                  ),
                                                  Positioned(
                                                    top: -5,
                                                    right: -5,
                                                    child: Pulse(
                                                      infinite: true,
                                                      child: CircleAvatar(
                                                        radius: 8,
                                                        backgroundColor: AppColors.secondary,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 32),
                                
                                // Copy
                                FadeInUp(
                                  delay: const Duration(milliseconds: 800),
                                  child: Column(
                                    children: [
                                      StatusBadge(
                                        label: 'Moving Forward',
                                        animate: false,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'Logistics\nPerfected.',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                          fontSize: 48,
                                          height: 0.9,
                                          letterSpacing: -2,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Experience the precision of the kinetic supply chain. Managed with clarity, delivered with speed.',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 48),
                          
                          // Actions
                          FadeInUp(
                            delay: const Duration(milliseconds: 1000),
                            child: Column(
                              children: [
                                KineticButton(
                                  onPressed: () => context.go('/login'),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Get Started'),
                                      SizedBox(width: 12),
                                      Icon(LucideIcons.arrowRight, color: Colors.white),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                KineticButton(
                                  onPressed: () {},
                                  isSecondary: true,
                                  child: const Center(child: Text('Track Order')),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Footer Stats
                          FadeInUp(
                            delay: const Duration(milliseconds: 1200),
                            child: Opacity(
                              opacity: 0.6,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _buildStat('120K+', 'Monthly\nDeliveries'),
                                  _buildStat('99.9%', 'On-Time\nAccuracy'),
                                  const Icon(LucideIcons.globe, size: 20),
                                  const Icon(LucideIcons.shieldCheck, size: 20),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: AppColors.primary,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w800,
            fontSize: 8,
            letterSpacing: 1,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

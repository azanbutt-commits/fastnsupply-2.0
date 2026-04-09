import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Header Anchor
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _DashboardHeader(),
          ),
          
          // Main Content
          Padding(
            padding: const EdgeInsets.only(top: 80.0),
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 90),
              child: Column(
                children: [
                  // Map Hero Section
                  FadeIn(
                    child: _MapHeroSection(),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Quick Actions Bento Grid
                        FadeInUp(
                          child: _QuickActionsGrid(),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Active Deliveries Section
                        FadeInUp(
                          delay: const Duration(milliseconds: 200),
                          child: _ActiveDeliveriesSection(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Floating Action Button
          Positioned(
            bottom: 80,
            right: 24,
            child: ZoomIn(
              delay: const Duration(milliseconds: 1000),
              child: KineticButton(
                onPressed: () => context.go('/create-delivery'),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.plus, color: Colors.white, size: 20),
                    SizedBox(width: 12),
                    Text('Create Delivery', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
          ),
          
          // Navigation
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomNavBar(),
          ),
        ],
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        border: const Border(
          bottom: BorderSide(color: Color(0xFFF1F1F1)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
               CircleAvatar(
                radius: 14,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop'),
              ),
               SizedBox(width: 8),
               Text(
                'FastSupply',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: AppColors.primary,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(LucideIcons.bell, color: AppColors.primary, size: 20),
            style: IconButton.styleFrom(
              backgroundColor: Colors.black.withOpacity(0.05),
              padding: const EdgeInsets.all(8),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapHeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1524661135282-ca158229341c?w=800&fit=crop'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            AppColors.primary,
            BlendMode.color,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.4),
              AppColors.background.withOpacity(0.1),
              AppColors.background,
            ],
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StatusBadge(label: 'Live Tracking'),
            const SizedBox(height: 8),
            Text(
              'Current\nEnvironment',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: 32,
                height: 0.9,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.0,
      children: [
        _buildBentoItem(
          context,
          'Track\nOrder',
          LucideIcons.milestone,
          AppColors.secondary,
          'Enter ID for updates',
        ),
        _buildBentoItem(
          context,
          'Order\nHistory',
          LucideIcons.history,
          AppColors.primary,
          '12 Completed',
          bgColor: AppColors.surfaceContainerHigh,
        ),
      ],
    );
  }

  Widget _buildBentoItem(BuildContext context, String title, IconData icon, Color color, String sub, {Color? bgColor}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: bgColor == null ? [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  height: 1.1,
                  color: AppColors.primary,
                ),
              ),
              Text(
                sub,
                style: TextStyle(
                  fontSize: 9,
                  color: AppColors.onSurfaceVariant.withOpacity(0.6),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActiveDeliveriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(

                    'Active Deliveries',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      color: AppColors.primary,
                      letterSpacing: -1,
                    ),
                  ),
                  Text(
                    'Real-time status of your kinetic shipments.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant.withOpacity(0.6),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('View All', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.secondary)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildActiveDeliveryCard(context),
      ],
    );
  }

  Widget _buildActiveDeliveryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1586524442408-a43a20eb1443?w=200&fit=crop'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'FS-82910-X',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                    ),
                    Text(
                      'Premium Tech-Pack Express',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.onSurfaceVariant.withOpacity(0.6),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const StatusBadge(label: 'In Transit'),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSimpleStat('ETA', '12 MINS'),
              _buildSimpleStat('Distance', '2.4 KM'),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 32.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.75,
                      backgroundColor: AppColors.surfaceContainerHigh,
                      valueColor: AlwaysStoppedAnimation(AppColors.secondary),
                      minHeight: 6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleStat(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            color: AppColors.onSurfaceVariant.withOpacity(0.5),
          ),
        ),
        Text(
          val,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
        ),
      ],
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(LucideIcons.home, 'Home', true),
          _buildNavItem(LucideIcons.package, 'Orders', false),
          _buildNavItem(LucideIcons.fileText, 'Activity', false),
          _buildNavItem(LucideIcons.user, 'Profile', false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AppColors.secondaryContainer.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? AppColors.secondary : AppColors.onSurfaceVariant.withOpacity(0.4), size: 24),
          if (active) const SizedBox(height: 4),
          if (active)
            Text(
              label.toUpperCase(),
              style: GoogleFonts.plusJakartaSans(
                fontSize: 8,
                fontWeight: FontWeight.w900,
                color: AppColors.secondary,
                letterSpacing: 1,
              ),
            ),
        ],
      ),
    );
  }
}

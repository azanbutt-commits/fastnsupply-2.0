import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class DriverDashboard extends StatelessWidget {
  const DriverDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  FadeInDown(
                    child: _buildDriverHeader(),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Status Toggle
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildStatusToggle(),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Quick Stats
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: Row(
                      children: [
                        Expanded(child: _buildDriverStat('Total Trips', '1,284', LucideIcons.truck)),
                        const SizedBox(width: 16),
                        Expanded(child: _buildDriverStat('Earnings', '\$12.4K', LucideIcons.dollarSign)),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Active Duty Assignments
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: _buildJobAssignments(),
                  ),
                ],
              ),
            ),
          ),
          
          // Back Button (Demo ONLY)
          Positioned(
            top: 48,
            left: 24,
            child: IconButton(
              onPressed: () => context.go('/login'),
              icon: const Icon(LucideIcons.chevronLeft, color: AppColors.primary),
            ),
          ),
          
          // Navigation
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _DriverNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildDriverHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppLogo(size: 32),
        const SizedBox(height: 16),
        Text(
          'Driver Dashboard',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            height: 0.9,
            letterSpacing: -1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'You are currently active in New York District.',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.onSurfaceVariant.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusToggle() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusBadge(label: 'On Duty'),
              const SizedBox(height: 8),
              const Text(
                'Accepting Orders',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
            ],
          ),
          Switch(
            value: true,
            onChanged: (val) {},
            activeColor: AppColors.secondary,
          ),
        ],
      ),
    );
  }

  Widget _buildDriverStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.secondaryContainer, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Colors.white),
          ),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 10,
              letterSpacing: 1,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobAssignments() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         const Text(
          'Assigned Tasks',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 18,
            color: AppColors.primary,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 12),
        _buildJobCard('FS-82910-X', 'Pickup: Warehouse Disto-9', 'ETA: 12 MINS'),
        const SizedBox(height: 16),
        _buildJobCard('FS-77124-K', 'Awaiting Pickup: Brooklyn', 'Ready in 5m', isSecondary: true),
      ],
    );
  }

  Widget _buildJobCard(String id, String location, String eta, {bool isSecondary = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSecondary ? AppColors.surfaceContainerHigh.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                id,
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
              ),
              const SizedBox(height: 2),
              Text(
                location,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.onSurfaceVariant.withOpacity(0.6),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                eta,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(LucideIcons.chevronRight, color: AppColors.primary),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.primary.withOpacity(0.05),
              padding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverNavBar extends StatelessWidget {
  const _DriverNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      padding: const EdgeInsets.all(8),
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
          _buildNavItem(LucideIcons.home, true),
          _buildNavItem(LucideIcons.map, false),
          _buildNavItem(LucideIcons.navigation, false),
          _buildNavItem(LucideIcons.user, false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: active ? AppColors.secondaryContainer.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Icon(icon, color: active ? AppColors.secondary : AppColors.onSurfaceVariant.withOpacity(0.4), size: 24),
    );
  }
}

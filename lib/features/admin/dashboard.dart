import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Global Header
                  FadeIn(
                    child: _buildAdminHeader(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Key Metrics
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildMetricsGrid(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Fleet Performance (Mock Visualization)
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: _buildPerformanceChart(context),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Alerts & Notifications
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: _buildSystemAlerts(),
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
        ],
      ),
    );
  }

  Widget _buildAdminHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppLogo(size: 24),
        const SizedBox(height: 16),
        Text(
          'Admin Console',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            height: 0.9,
            letterSpacing: -1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Global Logistics Overview & Fleet Control',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.onSurfaceVariant.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildMetricItem('Revenue', '\$142.8K', LucideIcons.trendingUp, AppColors.secondary),
        _buildMetricItem('Active Fleet', '482', LucideIcons.truck, AppColors.primary),
        _buildMetricItem('Pending', '1.2K', LucideIcons.clock, Colors.amber),
        _buildMetricItem('Delivered', '8.4K', LucideIcons.packageCheck, AppColors.onSurface),
      ],
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              Icon(icon, color: color, size: 16),
            ],
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceChart(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.kineticGradient,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fleet Efficiency',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  Text(
                    'Daily performance metrics',
                    style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                child: const Text('WEEKLY', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900)),
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Mock Bar Chart
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBar(0.4, 'MON'),
              _buildBar(0.7, 'TUE'),
              _buildBar(0.9, 'WED'),
              _buildBar(0.6, 'THU'),
              _buildBar(0.8, 'FRI'),
              _buildBar(0.5, 'SAT'),
              _buildBar(0.3, 'SUN'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double h, String label) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 80 * h,
          decoration: BoxDecoration(
            color: AppColors.secondaryContainer,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 8, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _buildSystemAlerts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Critical Alerts',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppColors.primary, letterSpacing: -1),
        ),
        const SizedBox(height: 12),
        _buildAlertCard('Fleet Overload', 'Area: Brooklyn Station-4', 'URGENT', Colors.red),
        const SizedBox(height: 16),
        _buildAlertCard('Weather Advisory', 'Snow expected in Northern District', 'MEDIUM', Colors.orange),
      ],
    );
  }

  Widget _buildAlertCard(String title, String sub, String priority, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                Text(sub, style: TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant.withOpacity(0.6), fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(priority, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class CreateDeliveryScreen extends StatelessWidget {
  const CreateDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(LucideIcons.chevronLeft, color: AppColors.primary),
        ),
        title: Text(
          'Create Delivery',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: AppColors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Indicator (Visual only)
            FadeInDown(
              child: _buildProgressHeader(),
            ),
            
            const SizedBox(height: 24),
            
            // Parcel Details Section
            FadeInLeft(
              child: _buildSectionHeader('Parcel Details', LucideIcons.package),
            ),
            const SizedBox(height: 12),
            FadeInRight(
              child: Column(
                children: [
                  _buildFormInput(context, 'Package Type', 'Electronics, Clothing, Document', LucideIcons.box),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: _buildFormInput(context, 'Weight (KG)', '0.5', LucideIcons.box)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildFormInput(context, 'Value (\$)', '100', LucideIcons.dollarSign)),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Pickup Section
            FadeInLeft(
              delay: const Duration(milliseconds: 200),
              child: _buildSectionHeader('Pickup Location', LucideIcons.mapPin),
            ),
            const SizedBox(height: 12),
            FadeInRight(
              delay: const Duration(milliseconds: 200),
              child: _buildFormInput(context, 'Address', '123 Logistics St, New York', LucideIcons.home),
            ),
            
            const SizedBox(height: 24),
            
            // Destination Section
            FadeInLeft(
              delay: const Duration(milliseconds: 400),
              child: _buildSectionHeader('Destination', LucideIcons.navigation),
            ),
            const SizedBox(height: 12),
            FadeInRight(
              delay: const Duration(milliseconds: 400),
              child: _buildFormInput(context, 'Receiver Address', '456 Delivery Ave, Brooklyn', LucideIcons.map),
            ),
            
            const SizedBox(height: 32),
            
            // Actions
            FadeInUp(
              delay: const Duration(milliseconds: 600),
              child: KineticButton(
                onPressed: () => context.go('/live-tracking'),
                child: const Center(child: Text('Next: Choose Service')),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Row(
      children: [
        _buildProgressDot(true, true),
        Expanded(child: Container(height: 2, color: AppColors.secondary)),
        _buildProgressDot(false, true),
        Expanded(child: Container(height: 2, color: AppColors.surfaceContainerHigh)),
        _buildProgressDot(false, false),
      ],
    );
  }

  Widget _buildProgressDot(bool active, bool completed) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: completed ? AppColors.secondary : (active ? AppColors.primary : AppColors.surfaceContainerHigh),
        shape: BoxShape.circle,
      ),
      child: Icon(
        completed ? LucideIcons.check : LucideIcons.circle,
        size: 14,
        color: Colors.white,
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.secondary, size: 24),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppColors.primary),
        ),
      ],
    );
  }

  Widget _buildFormInput(BuildContext context, String label, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.onSurfaceVariant.withOpacity(0.4),
              ),
              icon: Icon(icon, size: 20, color: AppColors.onSurfaceVariant),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}

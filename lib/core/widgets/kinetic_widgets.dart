import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import '../app_theme.dart';

class KineticButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final bool isSecondary;
  final bool isLarge;

  const KineticButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.isSecondary = false,
    this.isLarge = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(isLarge ? 40 : 20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isLarge ? 24 : 16,
          vertical: isLarge ? 12 : 8,
        ),
        decoration: BoxDecoration(
          gradient: isSecondary ? null : AppColors.kineticGradient,
          color: isSecondary ? AppColors.surfaceContainerHigh : null,
          borderRadius: BorderRadius.circular(isLarge ? 40 : 20),
          boxShadow: isSecondary
              ? null
              : [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
        ),
        child: DefaultTextStyle(
          style: GoogleFonts.plusJakartaSans(
            color: isSecondary ? AppColors.onSurface : Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: isLarge ? 15 : 13,
          ),
          child: child,
        ),
      ),
    );
  }
}

class GlassPanel extends StatelessWidget {
  final Widget child;
  final double blur;
  final Color? color;
  final BorderRadius? borderRadius;
  final Border? border;

  const GlassPanel({
    super.key,
    required this.child,
    this.blur = 24,
    this.color,
    this.borderRadius,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: color ?? AppColors.surface.withOpacity(0.7),
            borderRadius: borderRadius ?? BorderRadius.circular(16),
            border: border ??
                Border.all(
                  color: Colors.white.withOpacity(0.2),
                ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final bool animate;

  const StatusBadge({
    super.key,
    required this.label,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (animate)
            Pulse(
              infinite: true,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          if (animate) const SizedBox(width: 8),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: AppColors.onSecondaryContainer,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(size * 0.25),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Icon(
            Icons.inventory_2_outlined,
            color: AppColors.secondaryContainer,
            size: size * 0.6,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'FastSupply',
          style: GoogleFonts.plusJakartaSans(
            fontSize: size * 0.5,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            letterSpacing: -1,
          ),
        ),
      ],
    );
  }
}

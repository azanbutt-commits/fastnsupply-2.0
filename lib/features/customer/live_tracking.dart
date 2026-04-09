import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/app_theme.dart';
import '../../core/widgets/kinetic_widgets.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map Background (Mock)
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1524661135282-ca158229341c?w=1000&fit=crop'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // Back Button
          Positioned(
            top: 48,
            left: 24,
            child: FadeInDown(
              child: GlassPanel(
                borderRadius: BorderRadius.circular(50),
                child: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(LucideIcons.chevronLeft, color: AppColors.primary),
                ),
              ),
            ),
          ),
          
          // Tracking Details Panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: FadeInUp(
              child: _TrackingDetailsPanel(),
            ),
          ),
          
          // Floating Driver Marker (Mock)
          const Positioned(
            top: 200,
            right: 150,
            child: _DriverMarker(),
          ),
        ],
      ),
    );
  }
}

class _TrackingDetailsPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(32),
        topRight: Radius.circular(32),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Header: ID and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'FS-82910-X',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -1),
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
                const StatusBadge(label: 'In Transit'),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Timeline
            _buildTimelineStep(
              context,
              'Warehouse Disto-9',
              '09:40 AM',
              true,
              true,
            ),
            _buildTimelineStep(
              context,
              'In Transit - Upper East Side',
              'Expected 12:45 PM',
              false,
              true,
            ),
            _buildTimelineStep(
              context,
              'Delivery Destination',
              'Brooklyn, NY',
              false,
              false,
            ),
            
            const SizedBox(height: 32),
            
            // Driver Card
            _buildDriverCard(context),
            
            const SizedBox(height: 32),
            KineticButton(
              onPressed: () {},
              child: const Center(child: Text('Contact Driver')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(BuildContext context, String title, String time, bool completed, bool hasNext) {
    return SizedBox(
      height: 45,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: completed ? AppColors.secondary : (hasNext ? AppColors.primary : AppColors.surfaceContainerHigh),
                  shape: BoxShape.circle,
                ),
              ),
              if (hasNext)
                Expanded(
                  child: Container(
                    width: 2,
                    color: completed ? AppColors.secondary : AppColors.outlineVariant.withOpacity(0.5),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: completed ? AppColors.onSurface : AppColors.onSurfaceVariant.withOpacity(0.6),
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurfaceVariant.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDriverCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop'),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Marcus J.', style: TextStyle(fontWeight: FontWeight.w900)),
              Text('Professional Driver', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
            ],
          ),
          const Spacer(),
          const Icon(LucideIcons.star, color: Colors.amber, size: 16),
          const SizedBox(width: 4),
          const Text('4.9', style: TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _DriverMarker extends StatelessWidget {
  const _DriverMarker();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Pulse(
          infinite: true,
          child: GlassPanel(
             borderRadius: BorderRadius.circular(50),
             child: const Padding(
               padding: EdgeInsets.all(10.0),
               child: Icon(LucideIcons.truck, color: AppColors.primary, size: 24),
             ),
          ),
        ),
        Container(
          width: 2,
          height: 10,
          color: AppColors.primary,
        ),
      ],
    );
  }
}

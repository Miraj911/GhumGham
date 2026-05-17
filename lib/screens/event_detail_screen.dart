import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/event.dart';
import '../utils/responsive.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;
  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  bool _isGoing = false;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    final bannerH = (Responsive.height(context) * 0.24).clamp(160.0, 240.0);
    final hp = Responsive.hPadding(context);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: bannerH,
            pinned: true,
            backgroundColor: AppColors.orange,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.orange, AppColors.teal],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -20, right: -20,
                      child: Container(
                        width: 120, height: 120,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.08)),
                      ),
                    ),
                    Positioned(
                      bottom: 20, left: -30,
                      child: Container(
                        width: 100, height: 100,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.06)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(hp),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.title,
                                style: TextStyle(
                                  fontSize: Responsive.fontSize(context, 22, min: 18, max: 26),
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                )),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 12,
                              children: [
                                Row(mainAxisSize: MainAxisSize.min, children: [
                                  const Icon(Icons.location_on_outlined, color: Colors.white70, size: 13),
                                  const SizedBox(width: 3),
                                  Text(e.location,
                                      style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                ]),
                                Row(mainAxisSize: MainAxisSize.min, children: [
                                  const Icon(Icons.calendar_today_outlined, color: Colors.white70, size: 13),
                                  const SizedBox(width: 3),
                                  Text(e.dateLabel,
                                      style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                ]),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(hp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Going count
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Responsive.cardRadius(context)),
                      boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.people_outline, color: AppColors.orange, size: 20),
                        const SizedBox(width: 8),
                        Text('Going : ${e.goingCount}',
                            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
                        const Spacer(),
                        _GoingBadge(going: _isGoing),
                      ],
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 16)),
                  // Description
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Responsive.cardRadius(context)),
                      boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('About', style: AppTextStyles.subheading),
                        const SizedBox(height: 10),
                        Text(e.description,
                            style: AppTextStyles.body,
                            maxLines: _expanded ? null : 4,
                            overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () => setState(() => _expanded = !_expanded),
                          child: Text(_expanded ? 'show less...' : 'show more...',
                              style: AppTextStyles.caption.copyWith(color: AppColors.orange)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 16)),
                  // Organizer
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Responsive.cardRadius(context)),
                      boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.orange.withOpacity(0.15),
                          child: Text(e.organizer[0].toUpperCase(),
                              style: const TextStyle(
                                  color: AppColors.orange, fontWeight: FontWeight.w700, fontSize: 16)),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Organised by', style: AppTextStyles.caption),
                            Text(e.organizer,
                                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(hp, 12, hp, 28),
        decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 10, offset: Offset(0, -2))],
        ),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _isGoing = !_isGoing),
                icon: Icon(_isGoing ? Icons.check_circle : Icons.check_circle_outline, size: 18),
                label: Text(_isGoing ? "I'm going!" : "I'm coming"),
                style: ElevatedButton.styleFrom(
                    backgroundColor: _isGoing ? AppColors.teal : AppColors.orange),
              ),
            ),
            const SizedBox(width: 10),
            _IconActionButton(icon: Icons.phone_outlined, onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class _GoingBadge extends StatelessWidget {
  final bool going;
  const _GoingBadge({required this.going});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: going ? AppColors.teal.withOpacity(0.15) : AppColors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(going ? 'Going ✓' : 'Not going yet',
          style: AppTextStyles.caption.copyWith(
              color: going ? AppColors.teal : AppColors.subtext, fontWeight: FontWeight.w600)),
    );
  }
}

class _IconActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50, height: 50,
        decoration: BoxDecoration(
          color: AppColors.bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: AppColors.text, size: 20),
      ),
    );
  }
}

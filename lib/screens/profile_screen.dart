import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);
    final avatarRadius = Responsive.isSmall(context) ? 36.0 : 44.0;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 18, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Settings',
            style: TextStyle(
                fontSize: Responsive.fontSize(context, 17, min: 15, max: 19))),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Responsive.spacing(context, 24)),
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: avatarRadius * 2,
                      height: avatarRadius * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppColors.orange, AppColors.teal],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.orange.withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(Icons.person_rounded,
                          color: Colors.white, size: avatarRadius),
                    ),
                    Positioned(
                      bottom: 0, right: 0,
                      child: Container(
                        width: 26, height: 26,
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 13),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 12)),
              Text('Mirage',
                  style: AppTextStyles.subheading.copyWith(
                      fontSize: Responsive.fontSize(context, 18, min: 15, max: 22))),
              const SizedBox(height: 4),
              const Text('+61 400 000 000', style: AppTextStyles.caption),
              SizedBox(height: Responsive.spacing(context, 28)),

              _SettingsSection(
                hp: hp,
                items: [
                  _SettingsItem(icon: Icons.person_outline_rounded, label: 'Edit Profile', onTap: () {}),
                  _SettingsItem(icon: Icons.notifications_none_rounded, label: 'Notifications', onTap: () {}),
                  _SettingsItem(icon: Icons.lock_outline_rounded, label: 'Privacy', onTap: () {}),
                ],
              ),
              const SizedBox(height: 12),
              _SettingsSection(
                hp: hp,
                items: [
                  _SettingsItem(
                    icon: Icons.add_circle_outline_rounded,
                    label: 'Create Event',
                    onTap: () => Navigator.pushNamed(context, AppRoutes.createEvent),
                  ),
                  _SettingsItem(icon: Icons.history_rounded, label: 'My Events', onTap: () {}),
                ],
              ),
              const SizedBox(height: 12),
              _SettingsSection(
                hp: hp,
                items: [
                  _SettingsItem(icon: Icons.help_outline_rounded, label: 'Help & Support', onTap: () {}),
                  _SettingsItem(icon: Icons.info_outline_rounded, label: 'About', onTap: () {}),
                ],
              ),
              const SizedBox(height: 12),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: hp),
                child: GestureDetector(
                  onTap: () => _confirmSignOut(context),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))
                      ],
                    ),
                    child: const Center(
                      child: Text('Sign Out',
                          style: TextStyle(
                              color: AppColors.error,
                              fontWeight: FontWeight.w700,
                              fontSize: 15)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmSignOut(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out', style: AppTextStyles.subheading),
        content: const Text('Are you sure you want to sign out?', style: AppTextStyles.body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.subtext)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context)
                .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false),
            child: const Text('Sign Out',
                style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final List<_SettingsItem> items;
  final double hp;
  const _SettingsSection({required this.items, required this.hp});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hp),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))
          ],
        ),
        child: Column(
          children: items.map((item) {
            final isLast = items.last == item;
            return Column(
              children: [
                item,
                if (!isLast) const Divider(height: 1, indent: 52, color: AppColors.border),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _SettingsItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: AppColors.orange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.orange, size: 18),
      ),
      title: Text(label, style: AppTextStyles.body),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.subtext, size: 20),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}

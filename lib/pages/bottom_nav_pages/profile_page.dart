import 'package:material_ui/material_ui.dart';
import '../../theme/app_colors.dart';
import '../../widgets/nestora_demo_widgets.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onBack;

  const ProfilePage({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return NestoraTabLayout(
      title: 'My Profile',
      subtitle: 'Your NESTORA account.',
      onBack: onBack,

      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(18),
          ),

          child: Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.card,
                child: Icon(
                  Icons.person_outline,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NESTORA Customer',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      'customer@example.com',
                      style: TextStyle(
                        color: AppColors.card,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              TextButton(
                onPressed: () {
                  showDemoMessage(context, 'Edit profile coming soon');
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.background,
                  foregroundColor: AppColors.primary,
                ),
                child: const Text('Edit'),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        profileItem(
          context,
          Icons.inventory_2_outlined,
          'My Orders',
          'Track your furniture deliveries',
        ),

        profileItem(
          context,
          Icons.location_on_outlined,
          'Saved Addresses',
          'Manage delivery locations',
        ),

        profileItem(
          context,
          Icons.shopping_cart_outlined,
          'Payment Options',
          'Cash on Delivery',
        ),

        profileItem(
          context,
          Icons.settings_outlined,
          'Settings',
          'Preferences and notifications',
        ),

        profileItem(
          context,
          Icons.help_outline,
          'Help & Support',
          'Get assistance anytime',
        ),

        const SizedBox(height: 20),

        demoPanel(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(
              Icons.logout,
              color: AppColors.danger,
            ),
            title: const Text(
              'Log Out',
              style: TextStyle(
                color: AppColors.danger,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              showDemoMessage(context, 'Logout integration coming soon');
            },
          ),
        ),
      ],
    );
  }

  Widget profileItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),

      child: demoPanel(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),

        child: ListTile(
          contentPadding: EdgeInsets.zero,

          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.price),
          ),

          title: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),

          subtitle: Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),

          trailing: const Icon(Icons.chevron_right),

          onTap: () {
            showDemoMessage(context, '$title coming soon');
          },
        ),
      ),
    );
  }
}
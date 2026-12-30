import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class DemoFurniture {
  final String name;
  final int price;
  final String image;

  const DemoFurniture({
    required this.name,
    required this.price,
    required this.image,
  });
}

const demoSofa = DemoFurniture(
  name: 'Nordic Sofa',
  price: 44900,
  image: 'assets/images/sofa.png',
);

const demoChair = DemoFurniture(
  name: 'Accent Chair',
  price: 24500,
  image: 'assets/images/chair.png',
);

const demoLamp = DemoFurniture(
  name: 'Table Lamp',
  price: 6900,
  image: 'assets/images/lamp.png',
);

const demoProducts = [
  demoSofa,
  demoChair,
  demoLamp,
];

String formatPrice(int price) {
  final formatted = price.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );

  return 'Rs. $formatted';
}

void showDemoMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

class FurnitureImage extends StatelessWidget {
  final String image;
  final double width;
  final double height;

  const FurnitureImage({
    super.key,
    required this.image,
    this.width = double.infinity,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        image,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: AppColors.card,
            child: const Icon(
              Icons.chair_outlined,
              size: 35,
              color: AppColors.primary,
            ),
          );
        },
      ),
    );
  }
}

Widget demoPanel({
  required Widget child,
  EdgeInsets padding = const EdgeInsets.all(12),
}) {
  return Container(
    padding: padding,
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.border),
    ),
    child: child,
  );
}

class NestoraTabLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onBack;
  final List<Widget> children;
  final Widget? trailing;
  final bool showAssistant;

  const NestoraTabLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.children,
    this.trailing,
    this.showAssistant = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 46,

        leading: IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),

        actions: [
          if (showAssistant)
            IconButton(
              onPressed: () {
                showDemoMessage(context, 'AI feature coming soon');
              },
              icon: const Icon(Icons.smart_toy_outlined),
            ),

          IconButton(
            onPressed: () {
              showDemoMessage(context, 'No new notifications');
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 20),

          ...children,
        ],
      ),
    );
  }
}
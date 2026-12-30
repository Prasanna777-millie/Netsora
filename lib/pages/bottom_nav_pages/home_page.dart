import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color backgroundColor = Color(0xFFF7F5EF);
  static const Color primaryColor = Color(0xFF594638);
  static const Color cardColor = Color(0xFFECE5DA);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Header
            Row(
              children: [
                const Icon(
                  Icons.cottage_outlined,
                  color: primaryColor,
                  size: 30,
                ),

                const SizedBox(width: 8),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NESTORA',
                      style: TextStyle(
                        fontSize: 23,
                        color: primaryColor,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'Your Space, Your Style',
                      style: TextStyle(fontSize: 9),
                    ),
                  ],
                ),

                const Spacer(),

                IconButton(
                  onPressed: () {
                    showComingSoon(context);
                  },
                  icon: const Icon(Icons.smart_toy_outlined),
                ),

                IconButton(
                  onPressed: () {
                    showComingSoon(context);
                  },
                  icon: const Icon(Icons.notifications_none),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search furniture and decor...',
                hintStyle: const TextStyle(fontSize: 13),

                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(
                  onPressed: () {
                    showComingSoon(context);
                  },
                  icon: const Icon(Icons.tune),
                ),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Collection Banner
            Container(
              height: 190,
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        const Text(
                          'DISCOVER OUR COLLECTION',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.brown,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Style your dream house.',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 15),

                        ElevatedButton(
                          onPressed: () {
                            showComingSoon(context);
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                          ),

                          child: const Text('Shop Now →'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: furnitureImage(
                      'assets/images/collection.png',
                      Icons.chair_outlined,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Recommended Products
            sectionHeading(
              context,
              'Recommended for You',
              'View all',
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: productCard(
                    context,
                    'Sofa Set',
                    'Rs. 75,000',
                    'assets/images/sofa.png',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: productCard(
                    context,
                    'Console Table',
                    'Rs. 25,000',
                    'assets/images/console.png',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Categories
            sectionHeading(
              context,
              'Shop by Category',
              'See all',
            ),

            const SizedBox(height: 12),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CategoryItem(
                    icon: Icons.weekend_outlined,
                    name: 'Living',
                  ),
                ),

                Expanded(
                  child: CategoryItem(
                    icon: Icons.bed_outlined,
                    name: 'Bedroom',
                  ),
                ),

                Expanded(
                  child: CategoryItem(
                    icon: Icons.restaurant,
                    name: 'Dining',
                  ),
                ),

                Expanded(
                  child: CategoryItem(
                    icon: Icons.chair_alt_outlined,
                    name: 'Office',
                  ),
                ),

                Expanded(
                  child: CategoryItem(
                    icon: Icons.local_florist_outlined,
                    name: 'Decor',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Design My Room
            Container(
              height: 155,

              decoration: BoxDecoration(
                color: const Color(0xFFE4E8DA),
                borderRadius: BorderRadius.circular(20),
              ),

              clipBehavior: Clip.antiAlias,

              child: Row(
                children: [
                  Expanded(
                    child: furnitureImage(
                      'assets/images/room.png',
                      Icons.meeting_room_outlined,
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            'Design My Room',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Create your perfect space with style suggestions.',
                            style: TextStyle(fontSize: 11),
                          ),

                          const SizedBox(height: 12),

                          ElevatedButton(
                            onPressed: () {
                              showComingSoon(context);
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                            ),

                            child: const Text('Try Now →'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionHeading(
    BuildContext context,
    String title,
    String action,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        TextButton(
          onPressed: () {
            showComingSoon(context);
          },
          child: Text(
            '$action →',
            style: const TextStyle(
              color: primaryColor,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget productCard(
    BuildContext context,
    String name,
    String price,
    String image,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),

      clipBehavior: Clip.antiAlias,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(
            width: double.infinity,
            height: 125,
            child: furnitureImage(image, Icons.chair),
          ),

          Padding(
            padding: const EdgeInsets.all(8),

            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        price,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),

                CircleAvatar(
                  radius: 17,
                  backgroundColor: primaryColor,

                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      showComingSoon(context);
                    },
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                      size: 17,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget furnitureImage(String path, IconData fallbackIcon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),

      child: Image.asset(
        path,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,

        errorBuilder: (context, error, stackTrace) {
          return ColoredBox(
            color: cardColor,
            child: Center(
              child: Icon(
                fallbackIcon,
                size: 45,
                color: primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }

  void showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Feature coming soon'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.icon,
    required this.name,
  });

  final IconData icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: const EdgeInsets.symmetric(vertical: 12),

      decoration: BoxDecoration(
        color: const Color(0xFFECE5DA),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Icon(
            icon,
            color: const Color(0xFF594638),
            size: 25,
          ),

          const SizedBox(height: 8),

          Text(
            name,
            style: const TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

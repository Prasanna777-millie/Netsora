import 'package:material_ui/material_ui.dart';
import '../../theme/app_colors.dart';
import '../../widgets/nestora_demo_widgets.dart';

class ExplorePage extends StatefulWidget {
  final VoidCallback onBack;

  const ExplorePage({
    super.key,
    required this.onBack,
  });

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final products = [demoSofa, demoChair]
        .where((product) => product.name
            .toLowerCase()
            .contains(searchText.toLowerCase()))
        .toList();

    return NestoraTabLayout(
      title: 'Explore',
      subtitle: 'Find the perfect pieces for your home.',
      onBack: widget.onBack,
      showAssistant: true,

      children: [
        TextField(
          onChanged: (value) {
            setState(() {
              searchText = value;
            });
          },

          decoration: InputDecoration(
            hintText: 'Search furniture and decor...',
            hintStyle: const TextStyle(fontSize: 12),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              onPressed: () {
                showDemoMessage(context, 'Filters coming soon');
              },
              icon: const Icon(Icons.tune),
            ),
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 24),

        const Text(
          'Shop by room',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 165,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              roomCard('Living Room', 'assets/images/livinroom.png'),
              roomCard('Bedroom', 'assets/images/bed.png'),
              roomCard('Office', 'assets/images/office.png'),
            ],
          ),
        ),

        const SizedBox(height: 22),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Popular Picks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                showDemoMessage(context, 'More products coming soon');
              },
              child: const Text('View all →'),
            ),
          ],
        ),

        if (products.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: Text('No products found')),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 220,
            ),
            itemBuilder: (context, index) {
              return productCard(products[index]);
            },
          ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.primary),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Design My Room',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Find furniture that fits your style.',
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  showDemoMessage(context, 'Room design coming soon');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                ),
                child: const Text('Try'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget roomCard(String name, String image) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          FurnitureImage(image: image, height: 140),

          const SizedBox(height: 5),

          Text(name, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  Widget productCard(DemoFurniture product) {
    return demoPanel(
      padding: const EdgeInsets.all(7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FurnitureImage(
              image: product.image,
              height: double.infinity,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),

          Row(
            children: [
              Expanded(
                child: Text(
                  formatPrice(product.price),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.price,
                  ),
                ),
              ),

              IconButton(
                onPressed: () {
                  showDemoMessage(context, 'Cart integration coming soon');
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
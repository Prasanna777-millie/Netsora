import 'package:material_ui/material_ui.dart';
import 'package:nestora/theme/app_colors.dart';
import 'package:nestora/widgets/nestora_demo_widgets.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  final List<DemoFurniture> items = [...demoProducts];

  @override
  Widget build(BuildContext context) {
    return NestoraTabLayout(
      title: 'My Wishlist',
      subtitle: 'Furniture you saved for later.',
      onBack: widget.onBack,

      trailing: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '♡ ${items.length} items',
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.price,
          ),
        ),
      ),

      children: [
        if (items.isEmpty) const Center(child: Text('Your wishlist is empty')),

        ...items.map((product) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: wishlistCard(product),
          );
        }),
      ],
    );
  }

  Widget wishlistCard(DemoFurniture product) {
    return demoPanel(
      child: Row(
        children: [
          FurnitureImage(
            image: product.image,
            width: 105,
            height: 120,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          items.remove(product);
                        });
                      },
                      icon: const Icon(Icons.favorite_border),
                      color: AppColors.danger,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 32,
                        height: 32,
                      ),
                    ),
                  ],
                ),

                Text(
                  formatPrice(product.price),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.price,
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      showDemoMessage(
                        context,
                        'Cart integration coming soon',
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 16),

                        SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            'Add to Cart',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),

                        Icon(Icons.add, size: 17),
                      ],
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
}

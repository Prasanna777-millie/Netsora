import 'package:material_ui/material_ui.dart';
import '../../theme/app_colors.dart';
import '../../widgets/nestora_demo_widgets.dart';

class CartPage extends StatefulWidget {
  final VoidCallback onBack;

  const CartPage({
    super.key,
    required this.onBack,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final Map<DemoFurniture, int> cartItems = {
    demoSofa: 1,
    demoLamp: 1,
  };

  int get subtotal {
    return cartItems.entries.fold(
      0,
      (total, item) => total + item.key.price * item.value,
    );
  }

  int get deliveryFee => cartItems.isEmpty ? 0 : 500;

  int get total => subtotal + deliveryFee;

  @override
  Widget build(BuildContext context) {
    return NestoraTabLayout(
      title: 'Shopping Cart',
      subtitle: 'Review your items before checkout.',
      onBack: widget.onBack,

      children: [
        if (cartItems.isEmpty)
          const Center(child: Text('Your cart is empty')),

        ...cartItems.entries.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: cartCard(item.key, item.value),
          );
        }),

        const SizedBox(height: 8),

        demoPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Order Summary',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              summaryRow('Subtotal', subtotal),

              const SizedBox(height: 12),

              summaryRow('Delivery Fee', deliveryFee),

              const Divider(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  Text(
                    formatPrice(total),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.price,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: cartItems.isEmpty
                ? null
                : () {
                    showDemoMessage(context, 'Checkout coming soon');
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Proceed to Checkout'),
          ),
        ),
      ],
    );
  }

  Widget cartCard(DemoFurniture product, int quantity) {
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
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          cartItems.remove(product);
                        });
                      },
                      icon: const Icon(Icons.delete_outline, size: 19),
                    ),
                  ],
                ),

                Text(
                  formatPrice(product.price * quantity),
                  style: const TextStyle(
                    color: AppColors.price,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: quantity > 1
                              ? () {
                                  setState(() {
                                    cartItems[product] = quantity - 1;
                                  });
                                }
                              : null,
                          icon: const Icon(Icons.remove, size: 17),
                        ),

                        Text('$quantity'),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              cartItems[product] = quantity + 1;
                            });
                          },
                          icon: const Icon(Icons.add, size: 17),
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
    );
  }

  Widget summaryRow(String label, int amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
          ),
        ),

        Text(
          formatPrice(amount),
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
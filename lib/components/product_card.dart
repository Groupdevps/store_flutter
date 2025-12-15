import 'package:flutter/material.dart';
import 'package:flutter_store/models/product.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final Function(Product, int) onAddToCard;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCard,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int amount = 0;

  void onAdd() {
    setState(() {
      amount++;
    });
  }

  void onRemove() {
    if (amount == 0) return;
    setState(() {
      amount--;
    });
  }

  void handleAddToCart() {
    if (amount == 0) return;
    widget.onAddToCard(widget.product, amount);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              widget.product.img!,
              fit: BoxFit.cover,
              width: double.infinity,
              cacheWidth: 400,
              cacheHeight: 300,
              errorBuilder: (_, __, ___) {
                return Image.asset(
                  'assets/images/product.jpg',
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.product.title!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '\$ ${widget.product.price}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: onRemove,
                    ),
                    Text(
                      amount.toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: onAdd,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: amount == 0 ? null : handleAddToCart,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Agregar al carrito'),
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

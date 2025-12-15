import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/providers/cart_provider.dart';

class CartFooter extends ConsumerWidget {
  final double total;
  const CartFooter({required this.total});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          Text(
            'Total: \$${total.toStringAsFixed(0)}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              onPay(context, ref);
              // ScaffoldMessenger.of(context).showSnackBar(
              //   const SnackBar(content: Text('Pago no implementado aun')),
              // );
            },
            child: const Text('Pagar'),
          ),
        ],
      ),
    );
  }
}

Future<void> onPay(BuildContext context, WidgetRef ref) async {
  ref.read(cartProvider.notifier).pay(context, ref);
}

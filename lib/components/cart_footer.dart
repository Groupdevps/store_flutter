import 'package:flutter/material.dart';

class CartFooter extends StatelessWidget {
  final double total;
  const CartFooter({required this.total});

  @override
  Widget build(BuildContext context) {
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
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pago no implementado aun')),
              );
            },
            child: const Text('Pagar'),
          ),
        ],
      ),
    );
  }
}

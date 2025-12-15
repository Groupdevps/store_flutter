import 'package:flutter/material.dart';
import 'package:flutter_store/components/product_card.dart';
import 'package:flutter_store/providers/cart_provider.dart';
import 'package:flutter_store/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/pages/cart_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Flutter Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 56, 4, 145),
        ),
      ),
      home: const MyHomePage(title: 'Flutter Store'),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  final List<Product> products = [
    Product(
      id: '1',
      title: 'Hamburguesa',
      price: 18000,
      img: 'https://picsum.photos/400/300?1',
    ),
    Product(
      id: '2',
      title: 'Pizza',
      price: 25000,
      img: 'https://picsum.photos/400/300?2',
    ),
    Product(
      id: '3',
      title: 'Hot Dog',
      price: 12.000,
      img: 'https://picsum.photos/400/300?3',
    ),
    Product(
      id: '4',
      title: 'Papas',
      price: 8.000,
      img: 'https://picsum.photos/400/300?4',
    ),
  ];
  void addToCart(dynamic product, amount) {
    setState(() {
      ref.read(cartProvider.notifier).addToCart(product, amount);

      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.title} agregado al carrito ($amount)'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final itemsCount = ref.watch(cartItemsCountProvider);
    final total = ref.watch(cartToTotalProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: null,
                icon: const Icon(Icons.shopping_cart),
                tooltip: 'Shopping Cart',
              ),
              Positioned(
                right: 3,
                top: 20,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$itemsCount',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),

          IconButton(
            onPressed: null,
            icon: const Icon(Icons.person),
            tooltip: 'User',
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.58,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return RepaintBoundary(
            child: ProductCard(product: product, onAddToCard: addToCart),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              '$itemsCount items | \$${total.toStringAsFixed(0)}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: itemsCount == 0
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
              child: const Text('Go to'),
            ),
          ],
        ),
      ),
    );
  }
}

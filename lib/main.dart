import 'package:flutter/material.dart';
import 'package:flutter_store/components/product_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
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

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final List<Map<String, String>> products = [
    {
      'title': 'Hamburguesa',
      'price': '\$18.000',
      // 'img': 'https://picsum.photos/400/300?1',
    },
    {
      'title': 'Pizza',
      'price': '\$25.000',
      'img': 'https://picsum.photos/400/300?2',
    },
    {
      'title': 'Hot Dog',
      'price': '\$12.000',
      'img': 'https://picsum.photos/400/300?3',
    },
    {
      'title': 'Papas',
      'price': '\$8.000',
      'img': 'https://picsum.photos/400/300?4',
    },
  ];
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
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
                  child: const Text(
                    '3',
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
          return ProductCard(
            title: product['title'],
            price: product['price'],
            img: product['img'],
            amount: product['amount'],
            onAdd: null,
            onRemove: null,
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
            const Text(
              '3 items | \$1.200',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            ElevatedButton(onPressed: null, child: const Text('Go to')),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'hola',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

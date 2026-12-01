
import 'package:flutter/material.dart';

void main() {
  runApp(const JikiApp());
}

const gold = Color(0xFFD7B779);
const background = Color(0xFF111722);
const cardColor = Color(0xFF202638);

class JikiApp extends StatelessWidget {
  const JikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JIKI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const JikiHome(),
    );
  }
}

class JikiHome extends StatelessWidget {
  const JikiHome({super.key});

  static const sections = [
    {'name': 'سوق جيكي', 'icon': Icons.storefront},
    {'name': 'مجلس جيكي', 'icon': Icons.forum},
    {'name': 'ساحة جيكي', 'icon': Icons.people},
    {'name': 'حكايات بلا أبواب', 'icon': Icons.auto_stories},
    {'name': 'ركن الهدوء', 'icon': Icons.spa},
    {'name': 'أكاديمية جيكي', 'icon': Icons.school},
    {'name': 'فرص جيكي', 'icon': Icons.work},
    {'name': 'جيجي', 'icon': Icons.auto_awesome},
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'JIKI',
            style: TextStyle(
              color: gold,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Icon(Icons.auto_awesome, color: gold, size: 65),
              const SizedBox(height: 14),
              const Text(
                'أهلاً بك في جيكي',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نصنع المهارة، ونمنح الحرية',
                style: TextStyle(color: gold, fontSize: 16),
              ),
              const SizedBox(height: 30),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sections.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final section = sections[index];
                  return Card(
                    color: cardColor,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        if (index == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MarketPage(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${section['name']} - سنفعّله في مرحلته',
                              ),
                            ),
                          );
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            section['icon'] as IconData,
                            color: gold,
                            size: 36,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            section['name'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              const Text(
                'JIKI — MORE THAN A BRAND',
                style: TextStyle(color: gold, letterSpacing: 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// نموذج المنتج
class Product {
  final String name;
  final String category;
  final String description;
  final double price;
  final IconData icon;

  const Product({
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.icon,
  });
}

// منتجات تجريبية
const products = [
  Product(
    name: 'حقيبة أنيقة',
    category: 'إكسسوارات',
    description: 'حقيبة يومية بتصميم أنيق وعملي.',
    price: 25000,
    icon: Icons.shopping_bag,
  ),
  Product(
    name: 'ساعة كلاسيكية',
    category: 'إكسسوارات',
    description: 'ساعة بتصميم كلاسيكي جميل.',
    price: 35000,
    icon: Icons.watch,
  ),
  Product(
    name: 'سماعات لاسلكية',
    category: 'إلكترونيات',
    description: 'سماعات للاستماع إلى الموسيقى والمكالمات.',
    price: 45000,
    icon: Icons.headphones,
  ),
  Product(
    name: 'مصباح ديكوري',
    category: 'المنزل',
    description: 'مصباح يضيف لمسة هادئة إلى غرفتك.',
    price: 18000,
    icon: Icons.light,
  ),
  Product(
    name: 'دفتر ملاحظات',
    category: 'القرطاسية',
    description: 'دفتر لتسجيل أفكارك وخططك.',
    price: 5000,
    icon: Icons.menu_book,
  ),
  Product(
    name: 'نظارات شمسية',
    category: 'إكسسوارات',
    description: 'نظارات بتصميم عصري.',
    price: 20000,
    icon: Icons.visibility,
  ),
];

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  String selectedCategory = 'الكل';
  String search = '';
  final List<Product> cart = [];

  final categories = [
    'الكل',
    'إكسسوارات',
    'إلكترونيات',
    'المنزل',
    'القرطاسية',
  ];

  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesCategory = selectedCategory == 'الكل' ||
          product.category == selectedCategory;
      final matchesSearch = product.name.contains(search);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void addToCart(Product product) {
    setState(() => cart.add(product));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('أُضيف ${product.name} إلى السلة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('سوق جيكي'),
          actions: [
            IconButton(
              icon: Badge(
                label: Text('${cart.length}'),
                isLabelVisible: cart.isNotEmpty,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartPage(cart: cart),
                  ),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (value) => setState(() => search = value),
                decoration: InputDecoration(
                  hintText: 'ابحثي عن منتج...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: cardColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: categories.map((category) {
                  final selected = selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: gold,
                      onSelected: (_) {
                        setState(() => selectedCategory = category);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 16, 18, 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'اكتشفي منتجات جيكي',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(child: Text('لا توجد منتجات مطابقة'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(14),
                      itemCount: filteredProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.76,
                      ),
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return ProductCard(
                          product: product,
                          onAdd: () => addToCart(product),
                          onOpen: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductPage(
                                  product: product,
                                  onAdd: () => addToCart(product),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;
  final VoidCallback onOpen;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: const Color(0xFF293247),
                child: Icon(product.icon, color: gold, size: 55),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(
                '${product.price.toStringAsFixed(0)} د.ع',
                style: const TextStyle(color: gold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: FilledButton.tonalIcon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_shopping_cart, size: 17),
                label: const Text('أضيفي للسلة'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductPage extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;

  const ProductPage({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل المنتج')),
        body: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(product.icon, color: gold, size: 110),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(product.category, style: const TextStyle(color: gold)),
              const SizedBox(height: 14),
              Text(product.description),
              const SizedBox(height: 18),
              Text(
                '${product.price.toStringAsFixed(0)} دينار عراقي',
                style: const TextStyle(
                  color: gold,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: () {
                  onAdd();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('إضافة إلى السلة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  final List<Product> cart;

  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double get total =>
      widget.cart.fold(0, (sum, product) => sum + product.price);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('سلة مشترياتي')),
        body: widget.cart.isEmpty
            ? const Center(child: Text('سلتك فارغة حالياً'))
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.cart.length,
                      itemBuilder: (context, index) {
                        final product = widget.cart[index];
                        return ListTile(
                          leading: Icon(product.icon, color: gold),
                          title: Text(product.name),
                          subtitle: Text(
                            '${product.price.toStringAsFixed(0)} د.ع',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () {
                              setState(() {
                                widget.cart.removeAt(index);
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          'المجموع: ${total.toStringAsFixed(0)} دينار عراقي',
                          style: const TextStyle(
                            color: gold,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'هذه سلة تجريبية. سنضيف إرسال الطلبات '
                          'وربطها بنظام جيكي في مرحلة لاحقة.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

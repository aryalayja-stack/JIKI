
import 'package:flutter/material.dart';

const Color marketBrown = Color(0xFF9B633B);
const Color marketGold = Color(0xFFD5AD75);
const Color marketBackground = Color(0xFFFAF6F0);

const List<String> marketCategories = [
  'الكل',
  'الإكسسوارات',
  'الإلكترونيات',
  'المنزل',
  'القرطاسية',
];

class MarketProduct {
  final int id;
  String name;
  String description;
  String category;
  double price;
  String imageUrl;
  int stock;

  MarketProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    this.imageUrl = '',
    this.stock = 10,
  });

  MarketProduct copy() {
    return MarketProduct(
      id: id,
      name: name,
      description: description,
      category: category,
      price: price,
      imageUrl: imageUrl,
      stock: stock,
    );
  }
}

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  final TextEditingController searchController =
      TextEditingController();

  String selectedCategory = 'الكل';
  String searchText = '';

  int nextId = 4;

  final Map<int, int> cart = {};

  final List<MarketProduct> products = [
    MarketProduct(
      id: 1,
      name: 'حقيبة أنيقة',
      description: 'حقيبة عملية وأنيقة للاستخدام اليومي.',
      category: 'الإكسسوارات',
      price: 15000,
      stock: 8,
    ),
    MarketProduct(
      id: 2,
      name: 'سماعات لاسلكية',
      description: 'سماعات مناسبة للاستماع اليومي.',
      category: 'الإلكترونيات',
      price: 25000,
      stock: 12,
    ),
    MarketProduct(
      id: 3,
      name: 'دفتر ملاحظات',
      description: 'دفتر أنيق لتسجيل الأفكار والملاحظات.',
      category: 'القرطاسية',
      price: 5000,
      stock: 20,
    ),
  ];

  List<MarketProduct> get filteredProducts {
    return products.where((product) {
      final matchesCategory = selectedCategory == 'الكل' ||
          product.category == selectedCategory;

      final matchesSearch = product.name
              .toLowerCase()
              .contains(searchText.toLowerCase()) ||
          product.description
              .toLowerCase()
              .contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  int get cartCount =>
      cart.values.fold(0, (total, quantity) => total + quantity);

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void addToCart(MarketProduct product) {
    if (product.stock <= 0) {
      showMessage('هذا المنتج غير متوفر حالياً');
      return;
    }

    final currentQuantity = cart[product.id] ?? 0;

    if (currentQuantity >= product.stock) {
      showMessage('وصلت إلى الكمية المتوفرة');
      return;
    }

    setState(() {
      cart[product.id] = currentQuantity + 1;
    });

    showMessage('تمت إضافة المنتج إلى السلة');
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> openCart() async {
    final updatedCart = await Navigator.push<Map<int, int>>(
      context,
      MaterialPageRoute(
        builder: (_) => CartPage(
          products: products,
          initialCart: Map<int, int>.from(cart),
        ),
      ),
    );

    if (updatedCart != null && mounted) {
      setState(() {
        cart
          ..clear()
          ..addAll(updatedCart);
      });
    }
  }

  Future<void> openAdmin() async {
    final updatedProducts = await Navigator.push<List<MarketProduct>>(
      context,
      MaterialPageRoute(
        builder: (_) => MarketAdminPage(
          initialProducts: products.map((p) => p.copy()).toList(),
          firstNewId: nextId,
        ),
      ),
    );

    if (updatedProducts != null && mounted) {
      setState(() {
        products
          ..clear()
          ..addAll(updatedProducts);

        nextId = products.isEmpty
            ? nextId
            : products.map((p) => p.id).reduce(
                  (a, b) => a > b ? a : b,
                ) +
                1;

        cart.removeWhere(
          (id, quantity) =>
              !products.any((product) => product.id == id),
        );
      });

      showMessage('تم تحديث منتجات السوق');
    }
  }

  void openProduct(MarketProduct product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsPage(
          product: product,
          onAdd: () => addToCart(product),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = filteredProducts;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: marketBackground,
        appBar: AppBar(
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            'سوق جيكي',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              tooltip: 'إدارة السوق',
              onPressed: openAdmin,
              icon: const Icon(Icons.admin_panel_settings),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  tooltip: 'سلة المشتريات',
                  onPressed: openCart,
                  icon: const Icon(Icons.shopping_cart_outlined),
                ),
                if (cartCount > 0)
                  Positioned(
                    top: 5,
                    right: 5,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: marketBrown,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.storefront,
                    color: marketGold,
                    size: 42,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'أهلاً بك في سوق جيكي',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 21,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'اكتشف المنتجات واختر ما يناسبك',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'ابحث عن منتج...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: marketBrown,
                  ),
                  suffixIcon: searchText.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchController.clear();
                            setState(() {
                              searchText = '';
                            });
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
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
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: marketCategories.map((category) {
                  final selected = selectedCategory == category;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: marketBrown,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : marketBrown,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
              child: Row(
                children: [
                  const Text(
                    'منتجات السوق',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: marketBrown,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${visibleProducts.length} منتج',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            Expanded(
              child: visibleProducts.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 55,
                            color: marketGold,
                          ),
                          SizedBox(height: 10),
                          Text('لم نعثر على منتجات'),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: visibleProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.70,
                      ),
                      itemBuilder: (context, index) {
                        final product = visibleProducts[index];

                        return ProductCard(
                          product: product,
                          onOpen: () => openProduct(product),
                          onAdd: () => addToCart(product),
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
  final MarketProduct product;
  final VoidCallback onOpen;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.onOpen,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: InkWell(
              onTap: onOpen,
              child: Container(
                color: const Color(0xFFF0E5D8),
                child: product.imageUrl.isNotEmpty
                    ? Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.shopping_bag,
                          color: marketBrown,
                          size: 55,
                        ),
                      )
                    : const Icon(
                        Icons.shopping_bag,
                        color: marketBrown,
                        size: 55,
                      ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(9, 8, 9, 2),
            child: Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9),
            child: Text(
              '${product.price.toStringAsFixed(0)} د.ع',
              style: const TextStyle(
                color: marketBrown,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(7),
            child: SizedBox(
              height: 36,
              child: ElevatedButton.icon(
                onPressed: product.stock > 0 ? onAdd : null,
                icon: const Icon(Icons.add_shopping_cart, size: 16),
                label: const Text(
                  'أضف للسلة',
                  style: TextStyle(fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: marketBrown,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailsPage extends StatelessWidget {
  final MarketProduct product;
  final VoidCallback onAdd;

  const ProductDetailsPage({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: marketBackground,
        appBar: AppBar(
          title: const Text('تفاصيل المنتج'),
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              height: 230,
              decoration: BoxDecoration(
                color: const Color(0xFFEADCCB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: product.imageUrl.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.shopping_bag,
                          size: 85,
                          color: marketBrown,
                        ),
                      ),
                    )
                  : const Icon(
                      Icons.shopping_bag,
                      size: 85,
                      color: marketBrown,
                    ),
            ),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.description,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 14),
            Text('التصنيف: ${product.category}'),
            const SizedBox(height: 8),
            Text('المتوفر: ${product.stock}'),
            const SizedBox(height: 18),
            Text(
              '${product.price.toStringAsFixed(0)} د.ع',
              style: const TextStyle(
                color: marketBrown,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: product.stock > 0
                  ? () {
                      onAdd();
                    }
                  : null,
              icon: const Icon(Icons.shopping_cart),
              label: const Text('إضافة إلى السلة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: marketBrown,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  final List<MarketProduct> products;
  final Map<int, int> initialCart;

  const CartPage({
    super.key,
    required this.products,
    required this.initialCart,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late Map<int, int> cart;

  @override
  void initState() {
    super.initState();
    cart = Map<int, int>.from(widget.initialCart);
  }

  MarketProduct? findProduct(int id) {
    for (final product in widget.products) {
      if (product.id == id) return product;
    }
    return null;
  }

  double get total {
    double result = 0;

    cart.forEach((id, quantity) {
      final product = findProduct(id);
      if (product != null) {
        result += product.price * quantity;
      }
    });

    return result;
  }

  void changeQuantity(int id, int amount) {
    final product = findProduct(id);

    setState(() {
      final newQuantity = (cart[id] ?? 0) + amount;

      if (newQuantity <= 0) {
        cart.remove(id);
      } else if (product != null &&
          newQuantity <= product.stock) {
        cart[id] = newQuantity;
      }
    });
  }

  Future<void> checkout() async {
    if (cart.isEmpty) return;

    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('إتمام الطلب'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'اسم الزبون',
                    ),
                  ),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'رقم الهاتف',
                    ),
                  ),
                  TextField(
                    controller: addressController,
                    decoration: const InputDecoration(
                      labelText: 'العنوان',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'المجموع: ${total.toStringAsFixed(0)} د.ع',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: marketBrown,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, false),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (nameController.text.trim().isEmpty ||
                      phoneController.text.trim().isEmpty ||
                      addressController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text('يرجى إكمال جميع المعلومات'),
                      ),
                    );
                    return;
                  }

                  Navigator.pop(dialogContext, true);
                },
                child: const Text('تأكيد الطلب'),
              ),
            ],
          ),
        );
      },
    );

    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();

    if (confirmed == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'تم تجهيز الطلب تجريبياً. لم يُرسل إلى الخادم بعد.',
          ),
        ),
      );

      Navigator.pop(context, <int, int>{});
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = cart.entries.toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: marketBackground,
        appBar: AppBar(
          title: const Text('سلة المشتريات'),
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
        ),
        body: entries.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.remove_shopping_cart,
                      size: 65,
                      color: marketGold,
                    ),
                    SizedBox(height: 12),
                    Text('سلتك فارغة'),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        final product = findProduct(entry.key);

                        if (product == null) {
                          return const SizedBox.shrink();
                        }

                        return Card(
                          child: ListTile(
                            title: Text(product.name),
                            subtitle: Text(
                              '${product.price.toStringAsFixed(0)} د.ع',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () =>
                                      changeQuantity(entry.key, -1),
                                  icon: const Icon(Icons.remove_circle),
                                ),
                                Text('${entry.value}'),
                                IconButton(
                                  onPressed: () =>
                                      changeQuantity(entry.key, 1),
                                  icon: const Icon(Icons.add_circle),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(18),
                    color: Colors.white,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              'المجموع الكلي',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${total.toStringAsFixed(0)} د.ع',
                              style: const TextStyle(
                                color: marketBrown,
                                fontWeight: FontWeight.bold,
                                fontSize: 19,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: checkout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: marketBrown,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(14),
                            ),
                            child: const Text('متابعة وإرسال الطلب'),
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
}

class MarketAdminPage extends StatefulWidget {
  final List<MarketProduct> initialProducts;
  final int firstNewId;

  const MarketAdminPage({
    super.key,
    required this.initialProducts,
    required this.firstNewId,
  });

  @override
  State<MarketAdminPage> createState() => _MarketAdminPageState();
}

class _MarketAdminPageState extends State<MarketAdminPage> {
  late List<MarketProduct> products;
  late int nextId;

  @override
  void initState() {
    super.initState();
    products = widget.initialProducts.map((p) => p.copy()).toList();
    nextId = widget.firstNewId;
  }

  Future<void> editProduct([MarketProduct? existing]) async {
    final result = await Navigator.push<MarketProduct>(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormPage(
          initialProduct: existing?.copy(),
          productId: existing?.id ?? nextId,
        ),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        final index =
            products.indexWhere((p) => p.id == result.id);

        if (index >= 0) {
          products[index] = result;
        } else {
          products.add(result);
          nextId++;
        }
      });
    }
  }

  Future<void> deleteProduct(MarketProduct product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف المنتج'),
        content: Text('هل تريدين حذف "${product.name}"؟'),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            child: const Text(
              'حذف',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() {
        products.removeWhere((p) => p.id == product.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: marketBackground,
        appBar: AppBar(
          title: const Text('إدارة سوق جيكي'),
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, products),
          ),
          actions: [
            IconButton(
              tooltip: 'حفظ التغييرات والعودة',
              onPressed: () => Navigator.pop(context, products),
              icon: const Icon(Icons.check),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
          onPressed: () => editProduct(),
          icon: const Icon(Icons.add),
          label: const Text('إضافة منتج'),
        ),
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'لوحة إدارة المنتجات',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: marketBrown,
                ),
              ),
            ),
            Expanded(
              child: products.isEmpty
                  ? const Center(child: Text('لا توجد منتجات'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(
                        left: 12,
                        right: 12,
                        bottom: 85,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];

                        return Card(
                          child: ListTile(
                            title: Text(product.name),
                            subtitle: Text(
                              '${product.price.toStringAsFixed(0)} د.ع • ${product.category}',
                            ),
                            leading: const Icon(
                              Icons.inventory_2,
                              color: marketBrown,
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') {
                                  editProduct(product);
                                } else if (value == 'delete') {
                                  deleteProduct(product);
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('تعديل'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('حذف'),
                                ),
                              ],
                            ),
                          ),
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

class ProductFormPage extends StatefulWidget {
  final MarketProduct? initialProduct;
  final int productId;

  const ProductFormPage({
    super.key,
    required this.initialProduct,
    required this.productId,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  late final TextEditingController nameController;
  late final TextEditingController descriptionController;
  late final TextEditingController priceController;
  late final TextEditingController stockController;
  late final TextEditingController imageController;

  String category = 'الإكسسوارات';

  @override
  void initState() {
    super.initState();

    final product = widget.initialProduct;

    nameController = TextEditingController(text: product?.name ?? '');
    descriptionController =
        TextEditingController(text: product?.description ?? '');
    priceController = TextEditingController(
      text: product == null ? '' : product.price.toStringAsFixed(0),
    );
    stockController = TextEditingController(
      text: product?.stock.toString() ?? '10',
    );
    imageController =
        TextEditingController(text: product?.imageUrl ?? '');

    category = product?.category ?? 'الإكسسوارات';
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    stockController.dispose();
    imageController.dispose();
    super.dispose();
  }

  void saveProduct() {
    final name = nameController.text.trim();
    final description = descriptionController.text.trim();
    final price = double.tryParse(priceController.text.trim());
    final stock = int.tryParse(stockController.text.trim());

    if (name.isEmpty ||
        description.isEmpty ||
        price == null ||
        price <= 0 ||
        stock == null ||
        stock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تحققي من الاسم والوصف والسعر والكمية'),
        ),
      );
      return;
    }

    final product = MarketProduct(
      id: widget.productId,
      name: name,
      description: description,
      category: category,
      price: price,
      stock: stock,
      imageUrl: imageController.text.trim(),
    );

    Navigator.pop(context, product);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: marketBackground,
        appBar: AppBar(
          title: Text(
            widget.initialProduct == null
                ? 'إضافة منتج'
                : 'تعديل المنتج',
          ),
          backgroundColor: marketBrown,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'اسم المنتج',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'وصف المنتج',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: category,
              decoration: const InputDecoration(
                labelText: 'التصنيف',
                border: OutlineInputBorder(),
              ),
              items: marketCategories
                  .where((item) => item != 'الكل')
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    category = value;
                  });
                }
              },
            ),
            const SizedBox(height: 14),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'السعر بالدينار العراقي',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: stockController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'الكمية المتوفرة',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: imageController,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'رابط صورة المنتج (اختياري حالياً)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: saveProduct,
              icon: const Icon(Icons.save),
              label: const Text('حفظ المنتج'),
              style: ElevatedButton.styleFrom(
                backgroundColor: marketBrown,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(const ClaireApp());
}

// CLAIRE RENK PALETİ
const Color blush = Color(0xFFF1C9D2);
const Color softPink = Color(0xFFF9E9EC);
const Color cream = Color(0xFFFFFAF7);
const Color rose = Color(0xFFB96F82);
const Color brown = Color(0xFF59434A);
const Color muted = Color(0xFF9B8589);

// ÜRÜN MODELİ
class Product {
  final int id;
  final String name;
  final String category;
  final String description;
  final double price;
  final String image;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'image': image,
    };
  }
}

// ÖRNEK JSON ÜRÜN VERİLERİ
const String productJson = '''
[
  {
    "id": 1,
    "name": "Soft Pink Blazer",
    "category": "Giyim",
    "description": "Zarif kesimi ve yumuşak dokusuyla günlük kombinlerinize şıklık katan modern blazer ceket.",
    "price": 1899,
    "image": "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=700"
  },
  {
    "id": 2,
    "name": "Elegant Bag",
    "category": "Çanta",
    "description": "Minimal tasarımıyla her kombine uyum sağlayan şık ve kullanışlı çanta.",
    "price": 1450,
    "image": "https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=700"
  },
  {
    "id": 3,
    "name": "Classic Dress",
    "category": "Giyim",
    "description": "Zamansız tasarımıyla özel günlerde ve günlük hayatta tercih edebileceğiniz elbise.",
    "price": 2190,
    "image": "https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=700"
  },
  {
    "id": 4,
    "name": "Rose Perfume",
    "category": "Güzellik",
    "description": "Çiçeksi notalarıyla gününüze zarif ve hoş bir dokunuş katan parfüm.",
    "price": 990,
    "image": "https://images.unsplash.com/photo-1541643600914-78b084683601?w=700"
  },
  {
    "id": 5,
    "name": "Daily Sneakers",
    "category": "Ayakkabı",
    "description": "Konfor ve şıklığı bir araya getiren günlük sneaker modeli.",
    "price": 1750,
    "image": "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=700"
  },
  {
    "id": 6,
    "name": "Minimal Watch",
    "category": "Aksesuar",
    "description": "Sade ve zarif görünümüyle stilinizi tamamlayan modern saat.",
    "price": 1250,
    "image": "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=700"
  }
]
''';

final List<Product> products = (jsonDecode(productJson) as List)
    .map((item) => Product.fromJson(item))
    .toList();

// ANA UYGULAMA
class ClaireApp extends StatefulWidget {
  const ClaireApp({super.key});

  @override
  State<ClaireApp> createState() => _ClaireAppState();
}

class _ClaireAppState extends State<ClaireApp> {
  int cartCount = 0;

  void addToCart() {
    setState(() {
      cartCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CLAIRE',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: rose,
          primary: rose,
          surface: cream,
        ),
        fontFamily: 'Roboto',
      ),
      home: HomePage(
        cartCount: cartCount,
        onAddToCart: addToCart,
      ),
    );
  }
}

// ORTAK APP BAR
PreferredSizeWidget claireAppBar(
  String title,
  int cartCount, {
  bool showBack = false,
}) {
  return AppBar(
    backgroundColor: cream,
    elevation: 0,
    centerTitle: true,
    automaticallyImplyLeading: showBack,
    iconTheme: const IconThemeData(color: brown),
    title: Text(
      title,
      style: const TextStyle(
        color: brown,
        fontWeight: FontWeight.bold,
        letterSpacing: 3,
        fontSize: 21,
      ),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 18),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.shopping_bag_outlined, color: brown),
            ),
            if (cartCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: CircleAvatar(
                  radius: 9,
                  backgroundColor: rose,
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
      ),
    ],
  );
}

// ANA SAYFA
class HomePage extends StatelessWidget {
  final int cartCount;
  final VoidCallback onAddToCart;

  const HomePage({
    super.key,
    required this.cartCount,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final featured = products.take(2).toList();

    return Scaffold(
      appBar: claireAppBar('CLAIRE', cartCount),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 15),
          const Text(
            'DISCOVER YOUR STYLE',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: rose,
              letterSpacing: 3,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Zarafetin en güzel hali.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: brown,
              fontSize: 27,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 22),

          // VİTRİN ALANI
          Container(
            height: 190,
            decoration: BoxDecoration(
              color: softPink,
              borderRadius: BorderRadius.circular(24),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/claire_banner.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFF7DDE3), Color(0xFFECC1CB)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Icon(
                          Icons.local_florist_outlined,
                          size: 75,
                          color: Color(0xFFD99EAC),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  left: 20,
                  top: 35,
                  child: Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NEW COLLECTION',
                          style: TextStyle(
                            color: rose,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          'Kendine özel\nbir dokunuş.',
                          style: TextStyle(
                            color: brown,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Öne Çıkanlar',
                style: TextStyle(
                  color: brown,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductListPage(
                        cartCount: cartCount,
                        onAddToCart: onAddToCart,
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Tümünü Gör',
                  style: TextStyle(color: rose),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // ÖNE ÇIKAN ÜRÜNLER
          SizedBox(
            height: 255,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: featured.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 165,
                  child: ProductCard(
                    product: featured[index],
                    onTap: () => openProduct(
                      context,
                      featured[index],
                      cartCount,
                      onAddToCart,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: rose,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductListPage(
                      cartCount: cartCount,
                      onAddToCart: onAddToCart,
                    ),
                  ),
                );
              },
              child: const Text(
                'KOLEKSİYONU KEŞFET',
                style: TextStyle(
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Center(
            child: Text(
              'CLAIRE  •  DISCOVER YOUR STYLE',
              style: TextStyle(
                color: muted,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}

// ÜRÜN KARTI
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 13, bottom: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: blush.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.network(
                product.image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: softPink,
                    width: double.infinity,
                    child: const Icon(
                      Icons.image_outlined,
                      size: 45,
                      color: rose,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: brown,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${product.price.toStringAsFixed(0)} TL',
                    style: const TextStyle(
                      color: rose,
                      fontWeight: FontWeight.bold,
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

// ÜRÜN DETAYINA GEÇİŞ - ROUTE ARGUMENTS
void openProduct(
  BuildContext context,
  Product product,
  int cartCount,
  VoidCallback onAddToCart,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      settings: RouteSettings(arguments: product),
      builder: (_) => ProductDetailPage(
        cartCount: cartCount,
        onAddToCart: onAddToCart,
      ),
    ),
  );
}

// ÜRÜN LİSTESİ
class ProductListPage extends StatefulWidget {
  final int cartCount;
  final VoidCallback onAddToCart;

  const ProductListPage({
    super.key,
    required this.cartCount,
    required this.onAddToCart,
  });

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  String searchText = '';
  String selectedCategory = 'Tümü';

  final List<String> categories = [
    'Tümü',
    'Giyim',
    'Çanta',
    'Ayakkabı',
    'Güzellik',
    'Aksesuar',
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      final matchesSearch = product.name
          .toLowerCase()
          .contains(searchText.toLowerCase());

      final matchesCategory = selectedCategory == 'Tümü' ||
          product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: claireAppBar('KOLEKSİYON', widget.cartCount, showBack: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Ürün ara...',
                hintStyle: const TextStyle(color: muted),
                prefixIcon: const Icon(Icons.search, color: rose),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // KATEGORİ FİLTRELERİ
          SizedBox(
            height: 53,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 7,
                  ),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: blush,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? brown : muted,
                      fontSize: 12,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
                    child: Text(
                      'Aradığın ürün bulunamadı.',
                      style: TextStyle(color: muted),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: filteredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 13,
                      mainAxisSpacing: 13,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];

                      return ProductCard(
                        product: product,
                        onTap: () => openProduct(
                          context,
                          product,
                          widget.cartCount,
                          widget.onAddToCart,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ÜRÜN DETAY SAYFASI
class ProductDetailPage extends StatelessWidget {
  final int cartCount;
  final VoidCallback onAddToCart;

  const ProductDetailPage({
    super.key,
    required this.cartCount,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final product =
        ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: claireAppBar('ÜRÜN DETAYI', cartCount, showBack: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.network(
              product.image,
              height: 340,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 340,
                  color: softPink,
                  child: const Icon(
                    Icons.image_outlined,
                    color: rose,
                    size: 70,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 23),
          Text(
            product.category.toUpperCase(),
            style: const TextStyle(
              color: rose,
              letterSpacing: 3,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            product.name,
            style: const TextStyle(
              color: brown,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${product.price.toStringAsFixed(0)} TL',
            style: const TextStyle(
              color: rose,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: blush),
          const SizedBox(height: 12),
          const Text(
            'Ürün Hakkında',
            style: TextStyle(
              color: brown,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            product.description,
            style: const TextStyle(
              color: muted,
              fontSize: 14,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 30),

          // SEPETE EKLE
          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              onPressed: () {
                onAddToCart();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Ürün sepetine eklendi!'),
                    backgroundColor: rose,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text(
                'SEPETE EKLE',
                style: TextStyle(
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: rose,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              'CLAIRE  •  DISCOVER YOUR STYLE',
              style: TextStyle(
                color: muted,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

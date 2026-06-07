import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const KhatraPhoneApp());
}

// ─── Theme & Colors ───────────────────────────────────────────────────────────
class KhatraColors {
  static const bg = Color(0xFF080C14);
  static const surface = Color(0xFF0F1623);
  static const card = Color(0xFF131B2A);
  static const accent = Color(0xFF00E5FF);
  static const accentGlow = Color(0x4000E5FF);
  static const accentSecondary = Color(0xFF7B2FFF);
  static const text = Color(0xFFECF0FF);
  static const textMuted = Color(0xFF6B7A99);
  static const divider = Color(0xFF1E2A3D);
  static const red = Color(0xFFFF3B5C);
  static const green = Color(0xFF00E676);
}

// ─── Data Models ─────────────────────────────────────────────────────────────
class PhoneProduct {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final String tag;
  final double rating;
  final int reviews;
  final String chipset;
  final String display;
  final String camera;
  final String battery;
  final bool inStock;

  const PhoneProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    required this.tag,
    required this.rating,
    required this.reviews,
    required this.chipset,
    required this.display,
    required this.camera,
    required this.battery,
    required this.inStock,
  });

  int get discountPercent =>
      ((1 - price / originalPrice) * 100).round();
}

const List<PhoneProduct> kProducts = [
  PhoneProduct(
    id: '1',
    name: 'Galaxy S25 Ultra',
    brand: 'Samsung',
    price: 134999,
    originalPrice: 149999,
    imageUrl: 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400&q=80',
    tag: 'HOT',
    rating: 4.9,
    reviews: 2341,
    chipset: 'Snapdragon 8 Elite',
    display: '6.9" QHD+ 120Hz',
    camera: '200MP + 50MP + 10MP',
    battery: '5000mAh 45W',
    inStock: true,
  ),
  PhoneProduct(
    id: '2',
    name: 'iPhone 16 Pro Max',
    brand: 'Apple',
    price: 159999,
    originalPrice: 159999,
    imageUrl: 'https://images.unsplash.com/photo-1696446702183-cbd8ad9de89b?w=400&q=80',
    tag: 'NEW',
    rating: 4.8,
    reviews: 5120,
    chipset: 'A18 Pro',
    display: '6.9" OLED 120Hz',
    camera: '48MP Fusion + 12MP',
    battery: '4685mAh 27W',
    inStock: true,
  ),
  PhoneProduct(
    id: '3',
    name: 'OnePlus 13',
    brand: 'OnePlus',
    price: 89999,
    originalPrice: 99999,
    imageUrl: 'https://images.unsplash.com/photo-1574944985070-8f3ebc6b79d2?w=400&q=80',
    tag: 'DEAL',
    rating: 4.7,
    reviews: 1890,
    chipset: 'Snapdragon 8 Elite',
    display: '6.82" LTPO4 120Hz',
    camera: '50MP Hasselblad',
    battery: '6000mAh 100W',
    inStock: true,
  ),
  PhoneProduct(
    id: '4',
    name: 'Pixel 9 Pro XL',
    brand: 'Google',
    price: 109999,
    originalPrice: 119999,
    imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400&q=80',
    tag: 'AI',
    rating: 4.6,
    reviews: 987,
    chipset: 'Google Tensor G4',
    display: '6.8" LTPO OLED 120Hz',
    camera: '50MP + 48MP + 48MP',
    battery: '5060mAh 37W',
    inStock: true,
  ),
  PhoneProduct(
    id: '5',
    name: 'Xiaomi 15 Ultra',
    brand: 'Xiaomi',
    price: 99999,
    originalPrice: 119999,
    imageUrl: 'https://images.unsplash.com/photo-1565849904461-04a58ad377e0?w=400&q=80',
    tag: 'VALUE',
    rating: 4.5,
    reviews: 1456,
    chipset: 'Snapdragon 8 Elite',
    display: '6.73" AMOLED 120Hz',
    camera: '200MP Leica Quad',
    battery: '6000mAh 90W',
    inStock: true,
  ),
  PhoneProduct(
    id: '6',
    name: 'ASUS ROG Phone 9',
    brand: 'ASUS',
    price: 119999,
    originalPrice: 139999,
    imageUrl: 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?w=400&q=80',
    tag: 'GAMING',
    rating: 4.8,
    reviews: 743,
    chipset: 'Snapdragon 8 Elite',
    display: '6.78" AMOLED 165Hz',
    camera: '50MP Sony IMX890',
    battery: '5800mAh 65W',
    inStock: false,
  ),
];

const List<String> kCategories = [
  'All', 'Samsung', 'Apple', 'OnePlus', 'Google', 'Xiaomi', 'ASUS',
];

const List<String> kBannerTitles = [
  'Next-Gen Flagships',
  'Flagship Killers',
  'Gaming Beasts',
];
const List<String> kBannerSubs = [
  'Power. Precision. Performance.',
  'Premium specs. Honest prices.',
  'Dominate every frame.',
];

// ─── App ──────────────────────────────────────────────────────────────────────
class KhatraPhoneApp extends StatelessWidget {
  const KhatraPhoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khatra Phones',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: KhatraColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: KhatraColors.accent,
          surface: KhatraColors.surface,
        ),
        textTheme: GoogleFonts.spaceGroteskTextTheme(
          ThemeData.dark().textTheme,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ─── Home Screen ──────────────────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _selectedCategory = 0;
  String _searchQuery = '';
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  bool _showAppBarShadow = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _showAppBarShadow = _scrollController.offset > 10;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<PhoneProduct> get _filteredProducts {
    var products = kProducts;
    if (_selectedCategory != 0) {
      products = products
          .where((p) => p.brand == kCategories[_selectedCategory])
          .toList();
    }
    if (_searchQuery.isNotEmpty) {
      products = products
          .where((p) =>
              p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.brand.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KhatraColors.bg,
      extendBody: true,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildSearchBar()),
          SliverToBoxAdapter(child: _buildBannerCarousel()),
          SliverToBoxAdapter(child: _buildCategoryChips()),
          SliverToBoxAdapter(child: _buildSectionHeader('Featured Phones', '${_filteredProducts.length} devices')),
          _buildProductGrid(),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _showAppBarShadow
          ? KhatraColors.surface.withOpacity(0.95)
          : Colors.transparent,
      floating: true,
      pinned: false,
      elevation: 0,
      toolbarHeight: 64,
      flexibleSpace: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            // Logo
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [KhatraColors.accent, KhatraColors.accentSecondary],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'KHATRA',
                style: GoogleFonts.rajdhani(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  letterSpacing: 3,
                  color: Colors.black,
                ),
              ),
            ),
            const Spacer(),
            _iconBtn(Icons.favorite_border_rounded, badge: null),
            const SizedBox(width: 8),
            _iconBtn(Icons.shopping_bag_outlined, badge: '3'),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, {String? badge}) {
    return Stack(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: KhatraColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: KhatraColors.divider),
          ),
          child: Icon(icon, color: KhatraColors.text, size: 20),
        ),
        if (badge != null)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: KhatraColors.accent,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Container(
        decoration: BoxDecoration(
          color: KhatraColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: KhatraColors.divider),
          boxShadow: [
            BoxShadow(
              color: KhatraColors.accent.withOpacity(0.05),
              blurRadius: 20,
              spreadRadius: 0,
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _searchQuery = v),
          style: GoogleFonts.spaceGrotesk(color: KhatraColors.text),
          decoration: InputDecoration(
            hintText: 'Search phones, brands...',
            hintStyle: GoogleFonts.spaceGrotesk(color: KhatraColors.textMuted),
            prefixIcon: const Icon(Icons.search_rounded, color: KhatraColors.accent),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, color: KhatraColors.textMuted, size: 18),
                    onPressed: () => setState(() {
                      _searchQuery = '';
                      _searchController.clear();
                    }),
                  )
                : const Icon(Icons.tune_rounded, color: KhatraColors.textMuted, size: 18),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0),
    );
  }

  Widget _buildBannerCarousel() {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.88),
        itemCount: kBannerTitles.length,
        itemBuilder: (context, i) {
          final colors = [
            [KhatraColors.accent, KhatraColors.accentSecondary],
            [KhatraColors.accentSecondary, const Color(0xFFFF3B5C)],
            [const Color(0xFFFF6B00), KhatraColors.accentSecondary],
          ];
          return AnimatedContainer(
            duration: 300.ms,
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors[i],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                // Grid pattern overlay
                Positioned.fill(
                  child: CustomPaint(painter: _GridPainter()),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'KHATRA PICKS',
                          style: GoogleFonts.rajdhani(
                            fontSize: 11,
                            letterSpacing: 2,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        kBannerTitles[i],
                        style: GoogleFonts.rajdhani(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        kBannerSubs[i],
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Shop Now →',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ).animate(delay: (i * 100).ms).fadeIn().scale(begin: const Offset(0.95, 0.95));
        },
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: kCategories.length,
        itemBuilder: (context, i) {
          final selected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: AnimatedContainer(
              duration: 200.ms,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: selected ? KhatraColors.accent : KhatraColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? KhatraColors.accent : KhatraColors.divider,
                ),
                boxShadow: selected
                    ? [BoxShadow(color: KhatraColors.accentGlow, blurRadius: 12)]
                    : [],
              ),
              child: Center(
                child: Text(
                  kCategories[i],
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.black : KhatraColors.textMuted,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, String sub) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        children: [
          Container(width: 4, height: 20, decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [KhatraColors.accent, KhatraColors.accentSecondary],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          )),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.rajdhani(
                fontSize: 20, fontWeight: FontWeight.w700, color: KhatraColors.text,
              )),
              Text(sub, style: GoogleFonts.spaceGrotesk(
                fontSize: 12, color: KhatraColors.textMuted,
              )),
            ],
          ),
          const Spacer(),
          Text('View All', style: GoogleFonts.spaceGrotesk(
            fontSize: 13, color: KhatraColors.accent, fontWeight: FontWeight.w600,
          )),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;
    if (products.isEmpty) {
      return SliverToBoxAdapter(
        child: SizedBox(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off_rounded, color: KhatraColors.textMuted, size: 48),
                const SizedBox(height: 12),
                Text('No phones found', style: GoogleFonts.spaceGrotesk(color: KhatraColors.textMuted)),
              ],
            ),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, i) => PhoneCard(product: products[i], index: i),
          childCount: products.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.62,
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      (Icons.home_rounded, Icons.home_outlined, 'Home'),
      (Icons.explore_rounded, Icons.explore_outlined, 'Explore'),
      (Icons.shopping_bag_rounded, Icons.shopping_bag_outlined, 'Cart'),
      (Icons.person_rounded, Icons.person_outlined, 'Profile'),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: KhatraColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: KhatraColors.divider),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 30, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final selected = _navIndex == i;
          return GestureDetector(
            onTap: () => setState(() => _navIndex = i),
            child: AnimatedContainer(
              duration: 200.ms,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? KhatraColors.accent.withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    selected ? items[i].$1 : items[i].$2,
                    color: selected ? KhatraColors.accent : KhatraColors.textMuted,
                    size: 22,
                  ),
                  if (selected) ...[
                    const SizedBox(height: 2),
                    Text(
                      items[i].$3,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 10,
                        color: KhatraColors.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── Phone Card ───────────────────────────────────────────────────────────────
class PhoneCard extends StatefulWidget {
  final PhoneProduct product;
  final int index;
  const PhoneCard({super.key, required this.product, required this.index});

  @override
  State<PhoneCard> createState() => _PhoneCardState();
}

class _PhoneCardState extends State<PhoneCard> {
  bool _wishlisted = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {},
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: 150.ms,
        child: Container(
          decoration: BoxDecoration(
            color: KhatraColors.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: KhatraColors.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image section
              Expanded(
                flex: 5,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: SizedBox(
                        width: double.infinity,
                        child: Image.network(
                          p.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: KhatraColors.surface,
                            child: const Center(
                              child: Icon(Icons.smartphone, color: KhatraColors.textMuted, size: 48),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Gradient overlay
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, KhatraColors.card.withOpacity(0.6)],
                          ),
                        ),
                      ),
                    ),
                    // Tag
                    Positioned(
                      top: 10,
                      left: 10,
                      child: _buildTag(p.tag),
                    ),
                    // Wishlist
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () => setState(() => _wishlisted = !_wishlisted),
                        child: AnimatedContainer(
                          duration: 200.ms,
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _wishlisted
                                ? KhatraColors.red.withOpacity(0.2)
                                : Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            size: 16,
                            color: _wishlisted ? KhatraColors.red : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    // Out of stock
                    if (!p.inStock)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: KhatraColors.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: KhatraColors.red),
                              ),
                              child: Text('OUT OF STOCK',
                                style: GoogleFonts.rajdhani(
                                  color: KhatraColors.red,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                )),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Info section
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.brand.toUpperCase(),
                        style: GoogleFonts.rajdhani(
                          fontSize: 10,
                          letterSpacing: 1.5,
                          color: KhatraColors.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        p.name,
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: KhatraColors.text,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      // Rating
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 12, color: Color(0xFFFFC107)),
                          const SizedBox(width: 3),
                          Text('${p.rating}', style: GoogleFonts.spaceGrotesk(fontSize: 11, color: KhatraColors.textMuted)),
                          const SizedBox(width: 4),
                          Text('(${p.reviews})', style: GoogleFonts.spaceGrotesk(fontSize: 10, color: KhatraColors.textMuted)),
                        ],
                      ),
                      const Spacer(),
                      // Price
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (p.discountPercent > 0)
                                  Text(
                                    'NPR ${_formatPrice(p.originalPrice)}',
                                    style: GoogleFonts.spaceGrotesk(
                                      fontSize: 10,
                                      color: KhatraColors.textMuted,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                Text(
                                  'NPR ${_formatPrice(p.price)}',
                                  style: GoogleFonts.rajdhani(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: KhatraColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (p.discountPercent > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: KhatraColors.green.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '-${p.discountPercent}%',
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 10,
                                  color: KhatraColors.green,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Add to cart button
                      SizedBox(
                        width: double.infinity,
                        child: AnimatedContainer(
                          duration: 200.ms,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            gradient: p.inStock
                                ? const LinearGradient(
                                    colors: [KhatraColors.accent, KhatraColors.accentSecondary],
                                  )
                                : null,
                            color: p.inStock ? null : KhatraColors.divider,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              p.inStock ? 'Add to Cart' : 'Notify Me',
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ).animate(delay: (widget.index * 80).ms).fadeIn(duration: 400.ms).slideY(begin: 0.3, end: 0),
      ),
    );
  }

  Widget _buildTag(String tag) {
    final colors = {
      'HOT': KhatraColors.red,
      'NEW': KhatraColors.accent,
      'DEAL': KhatraColors.green,
      'AI': KhatraColors.accentSecondary,
      'VALUE': const Color(0xFFFFC107),
      'GAMING': const Color(0xFFFF6B00),
    };
    final c = colors[tag] ?? KhatraColors.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withOpacity(0.5)),
      ),
      child: Text(
        tag,
        style: GoogleFonts.rajdhani(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
          color: c,
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 100000) {
      return '${(price / 1000).toStringAsFixed(0)}K';
    }
    return price.toStringAsFixed(0);
  }
}

// ─── Grid Pattern Painter ─────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..strokeWidth = 0.5;
    const step = 20.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

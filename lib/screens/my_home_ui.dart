import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildHeader(),
                    buildSearchBar(),
                    SizedBox(height: 24,),
                    buildFeaturedBanner(),
                    SizedBox(height: 24,),
                    buildCategories(),
                    SizedBox(height: 32,),
                    buildTopSellingHeader(),
                    SizedBox(height: 16,),
                    buildProductGrid(),
                    SizedBox(height: 100,),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: buildBottomNavigationBar(),
    );
  }

  // Header Section
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              'Bring Home the\nPerfect Furniture!',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF2D2D2D),
                height: 1.2,
              ),
            ),
          ),
          _buildNotificationIcon(),
        ],
      ),
    );
  }

  // Notification Icon
  Widget _buildNotificationIcon() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.notifications_outlined,
        color: Color(0xFF2D2D2D),
        size: 24,
      ),
    );
  }

  // Search Bar
  Widget buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(child: _buildSearchField()),
          const SizedBox(width: 12),
          _buildFilterIcon(),
        ],
      ),
    );
  }

  // Search Field
  Widget _buildSearchField() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            color: Color(0xFF9E9E9E),
            size: 24,
          ),
          const SizedBox(width: 12),
          Text(
            'Search...',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: const Color(0xFF9E9E9E),
            ),
          ),
        ],
      ),
    );
  }

  // Filter Icon
  Widget _buildFilterIcon() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.tune,
        color: Color(0xFF2D2D2D),
        size: 24,
      ),
    );
  }

  // Featured Banner
  Widget buildFeaturedBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF2D5F5D),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2D5F5D).withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            _buildBannerImage(),
            _buildBannerContent(),
          ],
        ),
      ),
    );
  }

  // Banner Image with Gradient
  Widget _buildBannerImage() {
    return Positioned.fill(
      right: 0,
      bottom: 0,
      top: 0,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://i.pinimg.com/1200x/d6/e4/33/d6e433f5b9431851236249f5b82c0523.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container();
              },
            ),
            _buildBannerGradient(),
          ],
        ),
      ),
    );
  }

  // Banner Gradient Overlay
  Widget _buildBannerGradient() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF2D5F5D).withValues(alpha: 0.98),
            const Color(0xFF2D5F5D).withValues(alpha: 0.98),
            const Color(0xFF2D5F5D).withValues(alpha: 0.3),
          ],
        ),
      ),
    );
  }

  // Banner Content
  Widget _buildBannerContent() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDiscountBadge(),
          const SizedBox(height: 12),
          _buildBannerTitle(),
          const Spacer(),
          _buildBuyNowButton(),
        ],
      ),
    );
  }

  // Discount Badge
  Widget _buildDiscountBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF4A9C8C),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '25% off',
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  // Banner Title
  Widget _buildBannerTitle() {
    return Text(
      'LuxeLounge Sofa',
      style: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  // Buy Now Button
  Widget _buildBuyNowButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2D5F5D),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      child: Text(
        'Buy now',
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Categories Section
  Widget buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildCategoryItem(
            'https://i.pinimg.com/1200x/c8/18/74/c818743751ecb6fe6c244e1e5fcfd430.jpg',
            'Chair',
          ),
          _buildCategoryItem(
            'https://i.pinimg.com/1200x/d6/e4/33/d6e433f5b9431851236249f5b82c0523.jpg',
            'Sofa',
          ),
          _buildCategoryItem(
            'https://i.pinimg.com/736x/77/b6/69/77b6696a807a59c4e961abedc2c6da55.jpg',
            'Table',
          ),
          _buildCategoryItem(
            'https://i.pinimg.com/736x/ef/2d/21/ef2d218516e1bc0586150815bbac8bc0.jpg',
            'Cabinet',
          ),
        ],
      ),
    );
  }

  // Category Item
  Widget _buildCategoryItem(String imageUrl, String label) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.chair_outlined,
                  size: 32,
                  color: Color(0xFF2D5F5D),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF2D2D2D),
          ),
        ),
      ],
    );
  }

  // Top Selling Header
  Widget buildTopSellingHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Top Selling Products',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D2D2D),
            ),
          ),
          Text(
            'See all',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF9E9E9E),
            ),
          ),
        ],
      ),
    );
  }

  // Product Grid
  Widget buildProductGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(
            child: _buildProductCard(
              'https://i.pinimg.com/736x/78/a4/c1/78a4c1c27c5f443c00bc07c5f81d7381.jpg',
              'Arm Chair',
              '\$500',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildProductCard(
              'https://i.pinimg.com/736x/d7/83/a7/d783a74a8e044dbd6a94a978cc8408fc.jpg',
              'Sofa',
              '\$700',
            ),
          ),
        ],
      ),
    );
  }

  // Product Card
  Widget _buildProductCard(String imageUrl, String name, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductImage(imageUrl),
          _buildProductDetails(name, price),
        ],
      ),
    );
  }

  // Product Image
  Widget _buildProductImage(String imageUrl) {
    return Stack(
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.chair_outlined,
                    size: 48,
                    color: Color(0xFF2D5F5D),
                  ),
                );
              },
            ),
          ),
        ),
        _buildFavoriteButton(),
      ],
    );
  }

  // Favorite Button
  Widget _buildFavoriteButton() {
    return Positioned(
      top: 12,
      right: 12,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.favorite_border,
          size: 20,
          color: Color(0xFF2D2D2D),
        ),
      ),
    );
  }

  // Product Details
  Widget _buildProductDetails(String name, String price) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF2D2D2D),
            ),
          ),
          const SizedBox(height: 4),
          _buildPriceAndActions(price),
        ],
      ),
    );
  }

  // Price and Action Buttons
  Widget _buildPriceAndActions(String price) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          price,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D2D2D),
          ),
        ),
        _buildActionButtons(),
      ],
    );
  }

  // Action Buttons (Cart & Arrow)
  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2D5F5D).withValues(alpha: .1),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCartButton(),
          const SizedBox(width: 8),
          _buildArrowButton(),
        ],
      ),
    );
  }

  // Cart Button
  Widget _buildCartButton() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Color(0xFFF5F5F5),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.shopping_bag_outlined,
        size: 18,
        color: Color(0xFF2D2D2D),
      ),
    );
  }

  // Arrow Button
  Widget _buildArrowButton() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Color(0xFF2D2D2D),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.arrow_outward,
        size: 18,
        color: Colors.white,
      ),
    );
  }

  // Bottom Navigation Bar
  Widget buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0a4332),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.favorite_border, 'Wishlist', 1),
              _buildNavItem(Icons.shopping_bag_outlined, 'Cart', 2),
              _buildNavItem(Icons.person_outline, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }

  // Navigation Item
  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.5),
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.5),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
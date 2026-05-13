import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const KhataBookHome()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: buildLogo(context),
      ),
    );
  }

  Widget buildLogo(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.1,
      ),
      child: Image.network(
        "https://upload.wikimedia.org/wikipedia/commons/f/f2/Khatabook-White-BG-Red-Logo-Horizontal.png",
        fit: BoxFit.contain,
      ),
    );
  }
}

class KhataBookHome extends StatefulWidget {
  const KhataBookHome({super.key});

  @override
  State<KhataBookHome> createState() => _KhataBookHomeState();
}

class _KhataBookHomeState extends State<KhataBookHome> {
  int _selectedIndex = 0;
  int _selectedTab = 0; // 0 for CUSTOMERS, 1 for SUPPLIERS

  // Sample customer data
  final List<Map<String, dynamic>> customers = [
    {
      'name': 'Mital Patel',
      'amount': '₹ 94,531',
      'time': '4 days ago',
      'initial': null,
    },
    {
      'name': 'Rahul',
      'amount': '₹ 327',
      'time': '11 months ago',
      'initial': 'R',
    },
    {'name': 'Bk', 'amount': '₹ 149', 'time': '2 years ago', 'initial': 'B'},
  ];

  // Sample supplier data
  final List<Map<String, dynamic>> suppliers = [
    {
      'name': 'ABC Suppliers',
      'amount': '₹ 15,000',
      'time': '1 week ago',
      'initial': 'A',
    },
    {
      'name': 'XYZ Trading',
      'amount': '₹ 8,500',
      'time': '2 weeks ago',
      'initial': 'X',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: const Color(0xFF0D47A1),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            buildTopBar(screenWidth, isSmallScreen),
            buildTabs(screenWidth, isSmallScreen),
            buildMainContent(screenWidth, screenHeight, isSmallScreen),

          ],
        ),
      ),
      bottomNavigationBar: buildBottomNavigationBar(screenWidth, isSmallScreen),
      floatingActionButton: buildFloatingActionButton(screenHeight, isSmallScreen),
    );
  }

  // Top Bar Widget
  Widget buildTopBar(double screenWidth, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.04),
      child: Row(
        children: [
          _buildBusinessIcon(isSmallScreen),
          SizedBox(width: screenWidth * 0.03),
          _buildBusinessName(screenWidth, isSmallScreen),
          const SizedBox(width: 8),
          _buildEditIcon(isSmallScreen),
          const Spacer(),
          _buildCoinsWidget(isSmallScreen),
        ],
      ),
    );
  }

  Widget _buildBusinessIcon(bool isSmallScreen) {
    return Container(
      width: isSmallScreen ? 28 : 30,
      height: isSmallScreen ? 28 : 30,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.book,
        color: Colors.white,
        size: isSmallScreen ? 20 : 24,
      ),
    );
  }

  Widget _buildBusinessName(double screenWidth, bool isSmallScreen) {
    final isMediumScreen = screenWidth >= 360 && screenWidth < 600;
    return Flexible(
      child: Text(
        'My Business',
        style: GoogleFonts.poppins(
          fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildEditIcon(bool isSmallScreen) {
    return Icon(
      Icons.edit,
      color: Colors.white,
      size: isSmallScreen ? 18 : 20,
    );
  }

  Widget _buildCoinsWidget(bool isSmallScreen) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 6 : 8,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildCoinIcon(isSmallScreen),
              SizedBox(width: isSmallScreen ? 4 : 8),
              Text(
                '0',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: isSmallScreen ? 14 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        _buildNotificationBadge(),
      ],
    );
  }

  Widget _buildCoinIcon(bool isSmallScreen) {
    return Container(
      width: isSmallScreen ? 18 : 20,
      height: isSmallScreen ? 18 : 20,
      decoration: const BoxDecoration(
        color: Colors.amber,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          Icons.currency_rupee,
          color: Colors.white,
          size: isSmallScreen ? 12 : 14,
        ),
      ),
    );
  }

  Widget _buildNotificationBadge() {
    return Positioned(
      right: 0,
      top: 0,
      child: Container(
        width: 12,
        height: 12,
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            '1',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Tabs Widget
  Widget buildTabs(double screenWidth, bool isSmallScreen) {
    final isMediumScreen = screenWidth >= 360 && screenWidth < 600;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedTab = 0;
              });
            },
            child: _buildTab('CUSTOMERS', _selectedTab == 0, isSmallScreen, isMediumScreen),
          ),
          SizedBox(width: screenWidth * 0.08),
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedTab = 1;
              });
            },
            child: _buildTab('SUPPLIERS', _selectedTab == 1, isSmallScreen, isMediumScreen),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(
      String title,
      bool isSelected,
      bool isSmallScreen,
      bool isMediumScreen,
      ) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: isSmallScreen ? 12 : (isMediumScreen ? 13 : 14),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        if (isSelected) _buildTabIndicator(isSmallScreen),
      ],
    );
  }

  Widget _buildTabIndicator(bool isSmallScreen) {
    return Container(
      height: 3,
      width: isSmallScreen ? 60 : 80,
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.5),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  // Main Content Widget
  Widget buildMainContent(double screenWidth, double screenHeight, bool isSmallScreen) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: screenWidth * 0.02),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(0),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildSummaryCard(screenWidth, screenHeight, isSmallScreen),
              buildListCard(screenWidth, screenHeight, isSmallScreen),
              SizedBox(height: screenHeight * 0.15),
            ],
          ),
        ),
      ),
    );
  }

  // Summary Card Widget
  Widget buildSummaryCard(double screenWidth, double screenHeight, bool isSmallScreen) {
    return Container(
      margin: EdgeInsets.all(screenWidth * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Row(
              children: [
                _buildAmountColumn('You will give', '₹ 0', Colors.green, screenHeight, isSmallScreen),
                _buildDivider(screenHeight),
                _buildAmountColumn('You will get', '₹ 95,007', Colors.red, screenHeight, isSmallScreen),
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          _buildViewReportsButton(isSmallScreen),
        ],
      ),
    );
  }

  Widget _buildAmountColumn(String label, String amount, Color color, double screenHeight, bool isSmallScreen) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 12 : 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: screenHeight * 0.01),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount,
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 20 : 24,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(double screenHeight) {
    return Container(
      width: 1,
      height: screenHeight * 0.05,
      color: Colors.grey[300],
    );
  }

  Widget _buildViewReportsButton(bool isSmallScreen) {
    return Container(
      color: const Color(0xFF0D47A1).withValues(alpha: .1),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.picture_as_pdf,
              color: const Color(0xFF0D47A1),
              size: isSmallScreen ? 18 : 20,
            ),
            const SizedBox(width: 8),
            Text(
              'View Reports',
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 14 : 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF0D47A1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // List Card Widget
  Widget buildListCard(double screenWidth, double screenHeight, bool isSmallScreen) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSearchAndFilter(screenWidth, isSmallScreen),
          _buildItemList(screenWidth, screenHeight, isSmallScreen),
        ],
      ),
    );
  }

  // Search and Filter Widget
  Widget _buildSearchAndFilter(double screenWidth, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.04),
      child: Row(
        children: [
          Expanded(
            child: _buildSearchBar(screenWidth, isSmallScreen),
          ),
          SizedBox(width: screenWidth * 0.03),
          _buildCashbookButton(isSmallScreen),
        ],
      ),
    );
  }

  Widget _buildSearchBar(double screenWidth, bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
      ),
      height: isSmallScreen ? 44 : 48,
      decoration: BoxDecoration(
        color: const Color(0xFF0D47A1).withValues(alpha: .06),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Colors.grey,
            size: isSmallScreen ? 20 : 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _selectedTab == 0 ? 'Search Customer' : 'Search Supplier',
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 12 : 14,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              // filter action
            },
            child: Icon(
              Icons.filter_list,
              color: const Color(0xFF0D47A1),
              size: isSmallScreen ? 20 : 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCashbookButton(bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 8 : 10,
        vertical: isSmallScreen ? 9 : 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFF0D47A1).withValues(alpha: .2),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.menu_book,
            color: const Color(0xFF0D47A1),
            size: isSmallScreen ? 18 : 20,
          ),
          SizedBox(width: isSmallScreen ? 2 : 4),
          Text(
            'Cashbook',
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 10 : 12,
              color: const Color(0xFF0D47A1),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Item List Widget
  Widget _buildItemList(double screenWidth, double screenHeight, bool isSmallScreen) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(
        bottom: screenHeight * 0.02,
      ),
      itemCount: _selectedTab == 0 ? customers.length : suppliers.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        thickness: 1,
        color: Colors.grey[200],
        indent: screenWidth * 0.0,
        endIndent: screenWidth * 0.04,
      ),
      itemBuilder: (context, index) {
        final item = _selectedTab == 0 ? customers[index] : suppliers[index];
        return _buildListItem(
          name: item['name'],
          amount: item['amount'],
          time: item['time'],
          initial: item['initial'],
          isSmallScreen: isSmallScreen,
          screenWidth: screenWidth,
        );
      },
    );
  }

  // List Item Widget
  Widget _buildListItem({
    required String name,
    required String amount,
    required String time,
    String? initial,
    required bool isSmallScreen,
    required double screenWidth,
  }) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.04,
          vertical: isSmallScreen ? 10 : 12,
        ),
        child: Row(
          children: [
            _buildAvatar(initial, isSmallScreen),
            SizedBox(width: screenWidth * 0.03),
            _buildNameAndTime(name, time, isSmallScreen),
            _buildAmountAndRemind(amount, isSmallScreen),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(String? initial, bool isSmallScreen) {
    return Container(
      width: isSmallScreen ? 38 : 40,
      height: isSmallScreen ? 38 : 40,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: initial != null
          ? Center(
        child: Text(
          initial,
          style: GoogleFonts.poppins(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
      )
          : Icon(
        Icons.person,
        color: Colors.grey,
        size: isSmallScreen ? 20 : 24,
      ),
    );
  }

  Widget _buildNameAndTime(String name, String time, bool isSmallScreen) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 14 : 15,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 11 : 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountAndRemind(String amount, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          amount,
          style: GoogleFonts.poppins(
            fontSize: isSmallScreen ? 14 : 16,
            fontWeight: FontWeight.w500,
            color: Colors.red,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'REMIND',
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 10 : 11,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF0D47A1),
              ),
            ),
            const SizedBox(width: 2),
            Icon(
              Icons.arrow_forward_ios,
              size: isSmallScreen ? 9 : 10,
              color: const Color(0xFF0D47A1),
            ),
          ],
        ),
      ],
    );
  }

  // Floating Action Button Widget
  Widget buildFloatingActionButton(double screenHeight, bool isSmallScreen) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.01),
      child: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFFC2185B),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        icon: Icon(
          Icons.person_add,
          color: Colors.white,
          size: isSmallScreen ? 18 : 24,
        ),
        label: Text(
          _selectedTab == 0 ? 'ADD CUSTOMER' : 'ADD SUPPLIER',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: isSmallScreen ? 14 : 15,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // Bottom Navigation Bar Widget
  Widget buildBottomNavigationBar(double screenWidth, bool isSmallScreen) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildBottomNavBar(isSmallScreen),
        _buildCenterLoanButton(screenWidth),
      ],
    );
  }

  Widget _buildBottomNavBar(bool isSmallScreen) {
    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: Icons.people_outline,
            label: "Parties",
            index: 0,
            isSmallScreen: isSmallScreen,
          ),
          const SizedBox(width: 60),
          _buildNavItem(
            icon: Icons.more_horiz,
            label: "More",
            index: 2,
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required bool isSmallScreen,
  }) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFF0D47A1) : Colors.grey,
            size: isSmallScreen ? 22 : 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 11 : 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? const Color(0xFF0D47A1) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterLoanButton(double screenWidth) {
    return Positioned(
      top: -30,
      left: screenWidth / 2 - 35,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = 1;
          });
        },
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF0D47A1),
            border: Border.all(color: Colors.white, width: 5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Up to",
                style: GoogleFonts.poppins(
                  fontSize: 9,
                  color: Colors.white,
                ),
              ),
              Text(
                "₹5 LAKH",
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.orangeAccent,
                ),
              ),
              Text(
                "Loan",
                style: GoogleFonts.poppins(
                  fontSize: 9,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
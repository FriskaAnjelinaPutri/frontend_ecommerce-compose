import 'package:flutter/material.dart';
import 'product_list_screen.dart';
import 'user_list_screen.dart';
import 'review_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    ProductListScreen(),
    UserListScreen(),
    ReviewListScreen(),
  ];

  final List<String> _titles = const [
    'Products',
    'Users',
    'Reviews',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= BACKGROUND =================
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5E6D3), Color(0xFFFAF4EE)], // soft coklat
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // ================= APP BAR =================
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF7EF), // sedikit krem
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  alignment: Alignment.center,
                  child: Text(
                    _titles[_currentIndex],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A3E36), // coklat gelap
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),

            // ================= BODY =================
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: _screens[_currentIndex],
              ),
            ),
          ],
        ),
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7EF), // krem
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.brown.withOpacity(0.15),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color(0xFF8B5E3C), // coklat sedang
            unselectedItemColor: Colors.brown.shade200,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined, size: 26),
                activeIcon: Icon(Icons.shopping_bag, size: 28),
                label: 'Products',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline, size: 26),
                activeIcon: Icon(Icons.person, size: 28),
                label: 'Users',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.rate_review_outlined, size: 26),
                activeIcon: Icon(Icons.rate_review, size: 28),
                label: 'Reviews',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'app_bottom_nav.dart';
import 'search_screen.dart';

/// Home screen for the JAA Rentals luxury car-rental app.
///
/// Design: Figma "Home" (node 1:3445). Dark canvas with greeting header,
/// search bar, brand chips, "Recently Viewed" car cards and a floating
/// glassy bottom navigation bar.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _bg = Color(0xFF111111);
  static const _surface = Color(0xFF272727);
  static const _border = Color(0xFF535353);
  static const _yellow = Color(0xFFFFF500);
  static const _muted = Color(0xFFBEBEBE);
  static const _placeholder = Color(0xFFAFAFAF);
  static const _star = Color(0xFFDFB300);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
              children: [
                _header(),
                const SizedBox(height: 22),
                _searchRow(),
                const SizedBox(height: 22),
                _brandsRow(),
                const SizedBox(height: 30),
                _sectionHeader(),
                const SizedBox(height: 16),
                const _CarCard(
                  name: 'Fortuner GR',
                  price: r'$567,080',
                  rating: '4.9',
                ),
                const SizedBox(height: 12),
                const _CarCard(
                  name: 'Mercedes B-Max',
                  price: r'$245,000',
                  rating: '4.5',
                ),
              ],
            ),
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: AppBottomNav(activeIndex: 0),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello\nWelcome!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  height: 1.05,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.315,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Choose any Car Below!',
                style: TextStyle(color: _muted, fontSize: 16),
              ),
            ],
          ),
        ),
        _circleButton(Icons.notifications_none, size: 55, iconSize: 25),
      ],
    );
  }

  Widget _searchRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 55,
            padding: const EdgeInsets.symmetric(horizontal: 17),
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(45),
              border: Border.all(color: _border),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: _placeholder, size: 24),
                SizedBox(width: 7),
                Text(
                  'Search your dream car',
                  style: TextStyle(
                    color: _placeholder,
                    fontSize: 16,
                    letterSpacing: -0.315,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        _circleButton(Icons.tune, size: 55, iconSize: 25),
      ],
    );
  }

  Widget _circleButton(IconData icon, {required double size, double iconSize = 24}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _surface,
        shape: BoxShape.circle,
        border: Border.all(color: _border),
      ),
      child: Icon(icon, color: Colors.white, size: iconSize),
    );
  }

  Widget _brandsRow() {
    const brands = [
      ('Mercedes', 'assets/images/brand_mercedes.png'),
      ('BMW', 'assets/images/brand_bmw.png'),
      ('Porsche', 'assets/images/brand_porsche.png'),
      ('Renault', 'assets/images/brand_renault.png'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final (label, asset) in brands)
          Column(
            children: [
              Container(
                width: 67,
                height: 67,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: _surface,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(asset, fit: BoxFit.contain),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: const TextStyle(color: _muted, fontSize: 14),
              ),
            ],
          ),
      ],
    );
  }

  Widget _sectionHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Recently Viewed',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.315,
          ),
        ),
        Icon(Icons.more_horiz, color: _yellow, size: 24),
      ],
    );
  }
}

class _CarCard extends StatelessWidget {
  const _CarCard({
    required this.name,
    required this.price,
    required this.rating,
  });

  final String name;
  final String price;
  final String rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: HomeScreen._surface,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: HomeScreen._muted,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.315,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      price,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                ),
                child: Container(
                  width: 63,
                  height: 63,
                  decoration: const BoxDecoration(
                    color: HomeScreen._yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_outward,
                      color: Color(0xFF272727), size: 28),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.star, color: HomeScreen._star, size: 13),
              const SizedBox(width: 2),
              Text(
                rating,
                style: const TextStyle(
                  color: HomeScreen._muted,
                  fontSize: 12,
                  letterSpacing: -0.315,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Image.asset(
            'assets/images/car.png',
            height: 150,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}


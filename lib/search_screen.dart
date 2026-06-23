import 'package:flutter/material.dart';

import 'app_bottom_nav.dart';

/// Search results / car detail screen for JAA Rentals.
///
/// Design: Figma "Search" (node 1:3332). Dark canvas with a results header,
/// a search field, a white detail card (car render + spec sheet) and the
/// shared floating bottom navigation.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  static const _bg = Color(0xFF111111);
  static const _surface = Color(0xFF272727);
  static const _border = Color(0xFF535353);
  static const _yellow = Color(0xFFFFF500);
  static const _placeholder = Color(0xFFAFAFAF);
  static const _ink = Color(0xFF0A0A0A);
  static const _spec = Color(0xFF282828);
  static const _star = Color(0xFFDFB300);

  static const _specs = [
    ('Engine Type', 'Diesel'),
    ('TurboDisplacement', '2755 cc'),
    ('4Drive Train', '4X4'),
    ('Max Speed', '200KM/H'),
    ('Overall Length', '4795 mm'),
  ];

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
                _topRow(context),
                const SizedBox(height: 24),
                _searchRow(),
                const SizedBox(height: 24),
                _detailCard(),
              ],
            ),
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: AppBottomNav(activeIndex: 1),
          ),
        ],
      ),
    );
  }

  Widget _topRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).maybePop(),
          child: _circle(Icons.arrow_back),
        ),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '23,093 ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              TextSpan(
                text: 'Results',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ],
          ),
        ),
        _circle(Icons.favorite_border),
      ],
    );
  }

  Widget _searchRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 55,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(45),
              border: Border.all(color: _border),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: _placeholder, size: 24),
                const SizedBox(width: 7),
                const Expanded(
                  child: Text(
                    'Fortuner GR',
                    style: TextStyle(
                      color: _placeholder,
                      fontSize: 16,
                      letterSpacing: -0.315,
                    ),
                  ),
                ),
                const Icon(Icons.close, color: _placeholder, size: 22),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        _circle(Icons.tune),
      ],
    );
  }

  Widget _circle(IconData icon) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: _surface,
        shape: BoxShape.circle,
        border: Border.all(color: _border),
      ),
      child: Icon(icon, color: Colors.white, size: 25),
    );
  }

  Widget _detailCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '2025- Sport Edition',
                      style: TextStyle(color: Color(0xFF313131), fontSize: 16),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Fortuner GR',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 63,
                height: 63,
                decoration: const BoxDecoration(
                  color: _yellow,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_outward,
                    color: Color(0xFF272727), size: 28),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Image.asset('assets/images/car.png', height: 134, fit: BoxFit.contain),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                r'$567,080',
                style: TextStyle(
                  color: _ink,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.315,
                ),
              ),
              Row(
                children: [
                  _smallIcon(Icons.ios_share),
                  const SizedBox(width: 5),
                  _smallIcon(Icons.favorite_border),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final (label, value) in _specs) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: _spec, fontSize: 16),
                ),
                Text(
                  value,
                  style: const TextStyle(color: _spec, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          const Divider(color: Color(0xFFDFDFDF), height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Raja Saif',
                style: TextStyle(
                  color: _spec,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: _star, size: 15),
                  const SizedBox(width: 1),
                  const Text(
                    '4.9',
                    style: TextStyle(color: _spec, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallIcon(IconData icon) {
    return Container(
      width: 27,
      height: 27,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _border, width: 0.5),
      ),
      child: Icon(icon, color: _ink, size: 14),
    );
  }
}

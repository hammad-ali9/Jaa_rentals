import 'dart:ui';

import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'search_screen.dart';

/// Floating glassy bottom navigation shared across JAA Rentals screens.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.activeIndex});

  /// Index of the highlighted tab: 0 home, 1 search, 2 favorites, 3 edit.
  final int activeIndex;

  static const _yellow = Color(0xFFFFF500);
  static const _inactive = Color(0xFF484848);

  static const _icons = [
    Icons.home_outlined,
    Icons.search,
    Icons.favorite_border,
    Icons.edit_outlined,
  ];

  void _go(BuildContext context, int index) {
    final Widget? target = switch (index) {
      0 => const HomeScreen(),
      1 => const SearchScreen(),
      _ => null, // favorites / edit screens not built yet
    };
    if (target == null) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: 12 + MediaQuery.paddingOf(context).bottom,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(65),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            height: 76,
            decoration: BoxDecoration(
              color: const Color(0xFF272727).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(65),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var i = 0; i < _icons.length; i++)
                  _NavButton(
                    icon: _icons[i],
                    active: i == activeIndex,
                    onTap: i == activeIndex ? null : () => _go(context, i),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.active,
    this.onTap,
  });

  final IconData icon;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: active ? AppBottomNav._yellow : AppBottomNav._inactive,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 28,
          color: active ? const Color(0xFF272727) : Colors.white,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'home_screen.dart';

/// Welcome / onboarding screen for the JAA Rentals luxury car-rental app.
///
/// Design: Figma "Welcome" (node 1:3573). Dark canvas with a glowing iPhone
/// mockup above a rounded bottom sheet holding the headline, copy and CTA.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const _bg = Color(0xFF111111);
  static const _sheet = Color(0xFF272727);
  static const _yellow = Color(0xFFFFF500);
  static const _subtitle = Color(0xFFBEBEBE);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final phoneWidth = size.width * 0.76;
    final phoneHeight = phoneWidth / 0.489; // mockup aspect ratio 978:2000

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // Soft radial glow behind the phone.
          Positioned(
            top: size.height * 0.02,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: size.width * 0.95,
                height: size.height * 0.4,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0x33FFFFFF), Color(0x00111111)],
                    stops: [0.0, 0.7],
                  ),
                ),
              ),
            ),
          ),

          // iPhone mockup.
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: size.height * 0.045),
              child: Image.asset(
                'assets/images/iphone_mockup.png',
                width: phoneWidth,
                height: phoneHeight,
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // Bottom sheet with copy and CTA.
          Align(
            alignment: Alignment.bottomCenter,
            child: _BottomSheet(),
          ),
        ],
      ),
    );
  }
}

class _BottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: WelcomeScreen._sheet,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 25, 16, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Premium cars.\nEnjoy the luxury',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Rent luxury cars daily. Enjoy the excitement without breaking the bank!',
                style: TextStyle(
                  color: WelcomeScreen._subtitle,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 21),
              SizedBox(
                height: 62,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: WelcomeScreen._yellow,
                    foregroundColor: WelcomeScreen._sheet,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(73),
                    ),
                  ),
                  child: const Text(
                    "Let's Get Started",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.315,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 23),
              Center(
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(fontSize: 14, height: 1.25),
                    children: [
                      const TextSpan(
                        text: 'Already have an account? ',
                        style: TextStyle(color: Colors.white),
                      ),
                      TextSpan(
                        text: 'Sign In',
                        style: const TextStyle(
                          color: WelcomeScreen._yellow,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

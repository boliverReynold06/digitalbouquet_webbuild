import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const DigitalBouquetApp());
}

class DigitalBouquetApp extends StatelessWidget {
  const DigitalBouquetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'For Lovie',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const BouquetScreen(),
    );
  }
}

class BouquetScreen extends StatefulWidget {
  const BouquetScreen({super.key});

  @override
  State<BouquetScreen> createState() => _BouquetScreenState();
}

class _BouquetScreenState extends State<BouquetScreen> with SingleTickerProviderStateMixin {
  double? _noButtonX;
  double? _noButtonY;
  bool _sheSaidYes = false;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  // Calculates a random X and Y keeping the button safely inside the screen bounds
  void _dodgeCursor(double screenWidth, double screenHeight) {
    final random = Random();

    const buttonWidth = 100.0;
    const buttonHeight = 50.0;

    // Adding padding so it doesn't clip off the screen edges or go behind notches
    final maxSafeX = screenWidth - buttonWidth - 20;
    final maxSafeY = screenHeight - buttonHeight - 80;

    setState(() {
      // Jump anywhere between padding and max safe area
      _noButtonX = 10 + (random.nextDouble() * maxSafeX);
      _noButtonY = 40 + (random.nextDouble() * maxSafeY);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size to handle responsiveness for Web, Tablet, and Mobile
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 400;

    // Calculate initial button positions so they sit nicely next to each other
    final defaultYesButtonX = (screenSize.width / 2) - 110;
    final defaultNoButtonX = (screenSize.width / 2) + 10;
    // Place buttons near the bottom, adjusting for screen height
    final defaultY = screenSize.height - 120;

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFEFEBE9),
                Color(0xFFF8BBD0),
              ],
            ),
          ),
          child: _sheSaidYes
              ? _buildSuccessScreen()
              : _buildMainScreen(screenSize, isSmallScreen, defaultYesButtonX, defaultNoButtonX, defaultY),
        ),
      ),
    );
  }

  Widget _buildMainScreen(Size screenSize, bool isSmallScreen, double yesX, double noX, double defaultY) {
    // Responsive card width
    double cardWidth = isSmallScreen ? screenSize.width * 0.85 : 350;
    // Responsive bouquet size
    double bouquetSize = isSmallScreen ? 200 : 250;

    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Text(
                  "Hi, I made this bouquet for you!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 20 : 24,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4E342E),
                  ),
                ),
                const SizedBox(height: 30),

                // Animated Bouquet with your custom asset
                AnimatedBuilder(
                  animation: _animController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 10 * _animController.value),
                      child: child,
                    );
                  },
                  child: Container(
                    height: bouquetSize,
                    width: bouquetSize,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          )
                        ]
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/bouquet.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Responsive Glassmorphic Letter
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: cardWidth,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dear lovie,",
                            style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 18,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Happy monthsary baby, ILOVEYOU! Am proud of you always. Please don't push yourself too much po ha",
                            style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 16,
                                height: 1.5
                            ),
                          ),
                          const SizedBox(height: 20),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "Sincerely,\nJUTs",
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  fontSize: isSmallScreen ? 14 : 16,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                Text(
                  "Love mo ko loviee?",
                  style: TextStyle(
                    fontSize: isSmallScreen ? 20 : 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4E342E),
                  ),
                ),
                const SizedBox(height: 150),
              ],
            ),
          ),
        ),

        // YES Button
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          left: yesX,
          top: defaultY,
          child: SizedBox(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _sheSaidYes = true;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD81B60),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
              child: const Text("Yes", style: TextStyle(fontSize: 18)),
            ),
          ),
        ),

        // NO Button
        AnimatedPositioned(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOutCubic,
          left: _noButtonX ?? noX,
          top: _noButtonY ?? defaultY,
          child: MouseRegion(
            onEnter: (_) => _dodgeCursor(screenSize.width, screenSize.height),
            onHover: (_) => _dodgeCursor(screenSize.width, screenSize.height),
            child: GestureDetector(
              onPanDown: (_) => _dodgeCursor(screenSize.width, screenSize.height),
              onTapDown: (_) => _dodgeCursor(screenSize.width, screenSize.height),
              onTap: () => _dodgeCursor(screenSize.width, screenSize.height),
              child: SizedBox(
                width: 100,
                child: ElevatedButton(
                  onPressed: () => _dodgeCursor(screenSize.width, screenSize.height),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8D6E63),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text("No", style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite,
            color: Color(0xFFD81B60),
            size: 120,
          ),
          const SizedBox(height: 20),
          const Text(
            "Yey! Love you too! ❤️",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4E342E),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _sheSaidYes = false;
                _noButtonX = null;
                _noButtonY = null;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8D6E63),
              foregroundColor: Colors.white,
            ),
            child: const Text("Back"),
          )
        ],
      ),
    );
  }
}
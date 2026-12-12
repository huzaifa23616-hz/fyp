
import 'package:flutter/material.dart';
import 'login.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final Color purple = const Color(0xFF5636B5);
  final Color background = const Color(0xFFF8F6FF);

  final List<Map<String, String>> pages = [
    {
      'title': 'Understand Your Skin',
      'description':
      'Explore a smarter way to monitor your skin health.',
    },
    {
      'title': 'Smart Skin Analysis',
      'description':
      'Upload a skin image and explore AI-assisted insights.',
    },
    {
      'title': 'Monitor Your Progress',
      'description':
      'Keep track of your skin health journey in one place.',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final double imageSize =
    screenHeight < 650 ? 160 : screenHeight < 750 ? 200 : 230;

    final double titleSize = screenWidth < 400 ? 22 : 26;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              'Skin Nova AI',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: purple,
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Intelligent Skin Health Monitoring\nand Disease Detection System',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF6E6685),
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: SizedBox(
                          height: screenHeight < 650 ? 300 : 400,
                          child: PageView.builder(
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                currentPage = index;
                              });
                            },
                            itemCount: pages.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: imageSize,
                                      width: imageSize,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE9E1FF),
                                        borderRadius:
                                        BorderRadius.circular(35),
                                      ),
                                      child: Icon(
                                        index == 0
                                            ? Icons.health_and_safety
                                            : index == 1
                                            ? Icons.document_scanner_outlined
                                            : Icons.insights,
                                        size: imageSize * 0.4,
                                        color: purple,
                                      ),
                                    ),

                                    SizedBox(
                                      height: screenHeight < 650 ? 20 : 30,
                                    ),

                                    Text(
                                      pages[index]['title']!,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: titleSize,
                                        fontWeight: FontWeight.bold,
                                        color: purple,
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Text(
                                      pages[index]['description']!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF6E6685),
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          pages.length,
                              (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            height: 8,
                            width: currentPage == index ? 25 : 8,
                            decoration: BoxDecoration(
                              color: currentPage == index
                                  ? purple
                                  : const Color(0xFFD6CCF0),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Row(
                          children: [
                            if (currentPage != pages.length - 1)
                              TextButton(
                                onPressed: goToLogin,
                                child: Text(
                                  'Skip',
                                  style: TextStyle(color: purple),
                                ),
                              ),

                            const Spacer(),

                            ElevatedButton(
                              onPressed: () {
                                if (currentPage == pages.length - 1) {
                                  goToLogin();
                                } else {
                                  _pageController.nextPage(
                                    duration:
                                    const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: purple,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 15,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Text(
                                currentPage == pages.length - 1
                                    ? 'Get Started'
                                    : 'Next',
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

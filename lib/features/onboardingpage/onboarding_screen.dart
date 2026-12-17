import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/auth/register_screen_view.dart';

import 'onboarding_viewmodel.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  final OnboardingViewModel viewModel = OnboardingViewModel();

  final List<Map<String, dynamic>> pages = [
    {
      'icon': Icons.landscape,
      'title': 'Discover Adventures',
      'description': 'Explore beautiful trekking destinations and discover your next adventure.',
    },
    {
      'icon': Icons.people,
      'title': 'Plan Together',
      'description':
          'Create trekking events and invite your friends to join the journey.',
    },
    {
      'icon': Icons.explore,
      'title': 'Track Your Journey',
      'description': 'Keep your trekking plans organized with your personal trek calendar.',
    },
  ];

  void nextPage() {
    if (viewModel.isLastPage) {
      // Replace this with your sign-in navigation.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => RegisterScreenView()),
      );
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipPages() {
    pageController.animateToPage(
      2,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: skipPages,
                child: const Text('Skip'),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: viewModel.onPageChanged,
                itemBuilder: (context, index) {
                  final page = pages[index];

                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 220,
                          width: 220,
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.shade100,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            page['icon'],
                            size: 100,
                            color: Colors.teal,
                          ),
                        ),

                        const SizedBox(height: 40),

                        Text(
                          page['title'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          page['description'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            ListenableBuilder(
              listenable: viewModel,
              builder: (context, child) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          pages.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: viewModel.currentPage == index ? 24 : 8,
                            decoration: BoxDecoration(
                              color: viewModel.currentPage == index
                                  ? Colors.teal
                                  : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: nextPage,
                          child: Text(
                            viewModel.isLastPage ? 'Get Started' : 'Next',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/data/datasources/scanner_local_data_source.dart';
import '../../../auth/presentation/cubit/public_scanner_cubit.dart';
import '../../../auth/presentation/screens/auth_screen.dart';
import '../../data/models/onboarding_item_model.dart';
import '../widgets/capture_scan_card_content.dart';
import '../widgets/connect_sync_card_content.dart';
import '../widgets/onboarding_bottom_controls.dart';
import '../widgets/onboarding_top_bar.dart';
import '../widgets/understand_ai_card_content.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _cardIllustrations = const [
    CaptureScanCardContent(),
    ConnectSyncCardContent(),
    UnderstandAiCardContent(),
  ];

  void _onNextPressed() {
    if (_currentIndex < OnboardingItemModel.items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => PublicScannerCubit(ScannerLocalDataSource()),
          child: const AuthScreen(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = OnboardingItemModel.items[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(20),
            vertical: context.h(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OnboardingTopBar(onSkip: _finishOnboarding),
              SizedBox(height: context.h(16)),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: OnboardingItemModel.items.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _cardIllustrations[index];
                  },
                ),
              ),
              SizedBox(height: context.h(22)),
              Text(
                currentItem.stepTag,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(12),
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF388BF2),
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: context.h(10)),
              Text(
                currentItem.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(29),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0A1220),
                  height: 1.12,
                  letterSpacing: -0.8,
                ),
              ),
              SizedBox(height: context.h(12)),
              Text(
                currentItem.description,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(14),
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF64748B),
                  height: 1.45,
                ),
              ),
              SizedBox(height: context.h(22)),
              OnboardingBottomControls(
                currentIndex: _currentIndex,
                totalCount: OnboardingItemModel.items.length,
                onNext: _onNextPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
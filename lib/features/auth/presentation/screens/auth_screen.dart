import 'package:circle_tech/core/utils/responsive.dart';
import 'package:circle_tech/features/scanner_dashboard/presentation/screens/main_dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../scanner_dashboard/presentation/screens/public_scanner_dashboard.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_header_section.dart';
import '../widgets/google_auth_section.dart';
import '../widgets/public_scanner_mode_card.dart';
import '../widgets/smart_pen_vault_card.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1220),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(20),
            vertical: context.h(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: context.h(10)),

              // 1. الهيدر واللوجو الترحيبي
              const AuthHeaderSection(),
              SizedBox(height: context.h(30)),

              // 2. مسار الزائر (يفتح لوحة تحكم الزائر أولاً)
              PublicScannerModeCard(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PublicScannerDashboard(),
                    ),
                  );
                },
              ),
              SizedBox(height: context.h(16)),

              // 3. مسار القلم الذكي (مقفول حالياً بشارة SOON)
              const SmartPenVaultCard(),
              SizedBox(height: context.h(28)),

              // 4. قسم تسجيل الدخول بحساب جوجل المربوط بـ AuthCubit
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthAuthenticated) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MainDashboardScreen(),
                      ),
                          (route) => false,
                    );
                  } else if (state is AuthError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          state.message,
                          style: TextStyle(fontSize: context.sp(13)),
                        ),
                        backgroundColor: Colors.redAccent,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: context.h(16)),
                        child: const CircularProgressIndicator(
                          color: Color(0xFF2B7FFF),
                        ),
                      ),
                    );
                  }

                  return GoogleAuthSection(
                    onGoogleTap: () {
                      context.read<AuthCubit>().loginWithGoogle();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
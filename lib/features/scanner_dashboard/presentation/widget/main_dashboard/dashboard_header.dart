import 'package:circle_tech/core/utils/responsive.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  final VoidCallback onProfileTap;

  const DashboardHeader({
    super.key,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    final String displayLabel = user?.displayName?.split(' ').first ?? 'Profile';
    final String? photoUrl = user?.photoURL;

    return Row(
      children: [
        // أيقونة التطبيق الزرقاء
        Container(
          width: context.w(42),
          height: context.w(42),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF165DFF).withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.qr_code_scanner_rounded,
            color: Colors.white,
            size: context.w(23),
          ),
        ),
        SizedBox(width: context.w(10)),

        // الاسم والوصف
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Smart OCR',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(18.5),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: context.h(1)),
              Text(
                'Scan • Extract • Organize',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(11.5),
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF475569),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: context.w(8)),

        // كبسولة البروفايل على اليمين
        InkWell(
          onTap: onProfileTap,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.w(11),
              vertical: context.h(7),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFDCE7F9)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (photoUrl != null)
                  CircleAvatar(
                    radius: context.w(10),
                    backgroundImage: NetworkImage(photoUrl),
                  )
                else
                  Icon(
                    Icons.person_outline_rounded,
                    color: const Color(0xFF165DFF),
                    size: context.w(17),
                  ),
                SizedBox(width: context.w(6)),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: context.w(95)),
                  child: Text(
                    displayLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF165DFF),
                      fontSize: context.sp(12.5),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
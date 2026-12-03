import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class AiChatHeroBanner extends StatelessWidget {
  const AiChatHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.w(18),
        context.h(16),
        context.w(12),
        context.h(16),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEBF3FF), Color(0xFFD5E6FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.85),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // النصوص على اليسار تأخذ المساحة المتبقية بالكامل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: context.sp(18.5),
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                      height: 1.25,
                    ),
                    children: const [
                      TextSpan(text: 'Chat with your\n'),
                      TextSpan(
                        text: 'documents',
                        style: TextStyle(color: Color(0xFF165DFF)),
                      ),
                      TextSpan(text: ' & more!'),
                    ],
                  ),
                ),
                SizedBox(height: context.h(8)),
                Text(
                  'Ask questions, get summaries\nand insightful answers with AI.',
                  style: TextStyle(
                    fontSize: context.sp(12),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),

          // رسمة الروبوت على اليمين بأبعاد نسبية متناسقة
          const _ChatRobotIllustration(),
        ],
      ),
    );
  }
}

class _ChatRobotIllustration extends StatelessWidget {
  const _ChatRobotIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.w(104),
      height: context.w(116),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // هالة خلفية خفيفة
          Container(
            width: context.w(90),
            height: context.w(90),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),

          // جسم ورأس الروبوت
          Positioned(
            top: context.w(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // الأنتينا العلوية
                Container(
                  width: context.w(9),
                  height: context.w(9),
                  decoration: const BoxDecoration(
                    color: Color(0xFF2B7FFF),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: context.w(3),
                  height: context.w(7),
                  color: const Color(0xFF60A5FA),
                ),

                // الرأس مع السماعتين الجانبيتين
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: context.w(7),
                      height: context.w(22),
                      decoration: const BoxDecoration(
                        color: Color(0xFF165DFF),
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(6),
                        ),
                      ),
                    ),
                    Container(
                      width: context.w(66),
                      height: context.w(48),
                      padding: EdgeInsets.all(context.w(5.5)),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color:
                            const Color(0xFF165DFF).withValues(alpha: 0.18),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(
                                  Icons.keyboard_arrow_up_rounded,
                                  color: const Color(0xFF38BDF8),
                                  size: context.w(17),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_up_rounded,
                                  color: const Color(0xFF38BDF8),
                                  size: context.w(17),
                                ),
                              ],
                            ),
                            SizedBox(height: context.w(1)),
                            SizedBox(
                              width: context.w(12),
                              height: context.w(3),
                              child: const DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Color(0xFF38BDF8),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: context.w(7),
                      height: context.w(22),
                      decoration: const BoxDecoration(
                        color: Color(0xFF165DFF),
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // فقاعة الشات الزرقاء المتوهجة التي يمسكها الروبوت
          Positioned(
            bottom: context.w(4),
            left: context.w(8),
            child: Container(
              width: context.w(50),
              height: context.w(33),
              padding: EdgeInsets.symmetric(
                horizontal: context.w(8),
                vertical: context.w(6),
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF38BDF8), Color(0xFF165DFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                  bottomLeft: Radius.circular(3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 2.5,
                    width: context.w(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Container(
                    height: 2.5,
                    width: context.w(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Container(
                    height: 2.5,
                    width: context.w(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
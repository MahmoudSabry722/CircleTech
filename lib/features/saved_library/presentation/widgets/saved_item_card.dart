import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/saved_item_entity.dart';

class SavedItemCard extends StatelessWidget {
  final SavedItemEntity item;
  final VoidCallback onViewTap;
  final VoidCallback onEditTap;
  final VoidCallback onShareTap;
  final VoidCallback onExportOrDownloadTap;
  final VoidCallback onMoreTap;

  const SavedItemCard({
    super.key,
    required this.item,
    required this.onViewTap,
    required this.onEditTap,
    required this.onShareTap,
    required this.onExportOrDownloadTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. المعاينة المصغرة مع الشارة الملونة
          _ItemThumbnailPreview(item: item),
          SizedBox(width: context.w(10)),

          // 2. تفاصيل العنصر وأزرار الإجراءات
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان + شارة الدقة + زر الخيارات
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.sp(14.5),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(6)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(6.5),
                        vertical: context.h(3),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            color: const Color(0xFF15803D),
                            size: context.w(11),
                          ),
                          SizedBox(width: context.w(3)),
                          Text(
                            '${item.accuracy}% accurate',
                            style: TextStyle(
                              color: const Color(0xFF15803D),
                              fontSize: context.sp(9.5),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: onMoreTap,
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: EdgeInsets.only(left: context.w(2)),
                        child: Icon(
                          Icons.more_vert_rounded,
                          size: context.w(18),
                          color: const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(4)),

                // معاينة النص
                Text(
                  item.preview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(12),
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
                SizedBox(height: context.h(6)),

                // التاريخ والوقت
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: context.w(11.5),
                      color: const Color(0xFF64748B),
                    ),
                    SizedBox(width: context.w(5)),
                    Expanded(
                      child: Text(
                        item.formattedDate,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.sp(10.5),
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(10)),

                // أزرار الإجراءات (قابلة للتمرير أفقياً لمنع أي Overflow)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: item.isDownloadStyle
                        ? [
                      _ActionChip(
                        icon: Icons.visibility_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'View',
                        onTap: onViewTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.share_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'Share',
                        onTap: onShareTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.download_rounded,
                        iconColor: const Color(0xFF165DFF),
                        label: 'Download',
                        onTap: onExportOrDownloadTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.more_horiz_rounded,
                        iconColor: const Color(0xFF334155),
                        label: 'More',
                        onTap: onMoreTap,
                      ),
                    ]
                        : [
                      _ActionChip(
                        icon: Icons.visibility_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'View',
                        onTap: onViewTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.edit_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'Edit',
                        onTap: onEditTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.share_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'Share',
                        onTap: onShareTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _ActionChip(
                        icon: Icons.picture_as_pdf_rounded,
                        iconColor: const Color(0xFFEF4444),
                        label: 'Export PDF',
                        onTap: onExportOrDownloadTap,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemThumbnailPreview extends StatelessWidget {
  final SavedItemEntity item;

  const _ItemThumbnailPreview({required this.item});

  @override
  Widget build(BuildContext context) {
    final badgeConfig = _badgeConfig(item.badgeType);

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: context.w(78),
        height: context.h(96),
        decoration: BoxDecoration(
          color: const Color(0xFFF3EFE8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          children: [
            // محتوى معاينة مصغر حسب نوع الملف
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.w(8),
                context.h(8),
                context.w(8),
                context.h(26),
              ),
              child: _buildPreviewContent(context, item),
            ),

            // شارة النوع أسفل اليسار (OCR / Text / PDF / Audio / Chat)
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(7),
                  vertical: context.h(3.5),
                ),
                decoration: BoxDecoration(
                  color: badgeConfig.color,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      badgeConfig.icon,
                      size: context.w(10.5),
                      color: Colors.white,
                    ),
                    SizedBox(width: context.w(3.5)),
                    Text(
                      badgeConfig.label,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.sp(9),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewContent(BuildContext context, SavedItemEntity item) {
    if (item.badgeType == SavedBadgeType.pdf) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: context.sp(7.5),
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
            ),
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _MiniBar(height: context.h(11)),
              _MiniBar(height: context.h(18)),
              _MiniBar(height: context.h(14)),
              _MiniBar(height: context.h(25)),
              _MiniBar(height: context.h(30)),
            ],
          ),
        ],
      );
    }

    if (item.badgeType == SavedBadgeType.audio ||
        item.badgeType == SavedBadgeType.chat) {
      return Center(
        child: Icon(
          item.badgeType == SavedBadgeType.audio
              ? Icons.graphic_eq_rounded
              : Icons.forum_outlined,
          color: const Color(0xFF165DFF).withValues(alpha: 0.7),
          size: context.w(30),
        ),
      );
    }

    // معاينة سطور نصية لملفات OCR و Text
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: context.sp(8.5),
            fontWeight: FontWeight.w800,
            color: item.badgeType == SavedBadgeType.text
                ? const Color(0xFF1E3A8A)
                : const Color(0xFF0F172A),
          ),
        ),
        SizedBox(height: context.h(5)),
        ...List.generate(
          4,
              (i) => Container(
            margin: EdgeInsets.only(bottom: context.h(4.5)),
            height: 3,
            width: i == 3 ? context.w(38) : double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF94A3B8).withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ],
    );
  }

  ({String label, IconData icon, Color color}) _badgeConfig(
      SavedBadgeType type,
      ) {
    switch (type) {
      case SavedBadgeType.ocr:
        return (
        label: 'OCR',
        icon: Icons.qr_code_scanner_rounded,
        color: const Color(0xFF165DFF),
        );
      case SavedBadgeType.text:
        return (
        label: 'Text',
        icon: Icons.format_list_bulleted_rounded,
        color: const Color(0xFF7C3AED),
        );
      case SavedBadgeType.pdf:
        return (
        label: 'PDF',
        icon: Icons.picture_as_pdf_rounded,
        color: const Color(0xFF0D9488),
        );
      case SavedBadgeType.audio:
        return (
        label: 'Voice',
        icon: Icons.mic_rounded,
        color: const Color(0xFF2563EB),
        );
      case SavedBadgeType.chat:
        return (
        label: 'Chat',
        icon: Icons.chat_bubble_rounded,
        color: const Color(0xFF0284C7),
        );
    }
  }
}

class _MiniBar extends StatelessWidget {
  final double height;

  const _MiniBar({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.w(6.5),
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF60A5FA),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _ActionChip({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(9),
          vertical: context.h(5),
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: context.w(12.5), color: iconColor),
            SizedBox(width: context.w(4)),
            Text(
              label,
              style: TextStyle(
                fontSize: context.sp(10.5),
                fontWeight: FontWeight.w600,
                color: const Color(0xFF334155),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
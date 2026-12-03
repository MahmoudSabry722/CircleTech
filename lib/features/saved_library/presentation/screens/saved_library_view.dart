import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/saved_item_entity.dart';
import '../widgets/saved_category_tabs.dart';
import '../widgets/saved_item_card.dart';
import '../widgets/saved_library_header.dart';
import '../widgets/saved_library_hero_banner.dart';
import '../widgets/upgrade_promo_banner.dart';

class SavedLibraryView extends StatefulWidget {
  const SavedLibraryView({super.key});

  @override
  State<SavedLibraryView> createState() => _SavedLibraryViewState();
}

class _SavedLibraryViewState extends State<SavedLibraryView> {
  SavedCategory _selectedCategory = SavedCategory.documents;

  void _showComingSoonToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$message — جاهز لربط الـ Logic!',
          style: TextStyle(fontSize: context.sp(13)),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allItems = SavedItemEntity.sampleItems;
    final filteredItems = allItems
        .where((item) => item.category == _selectedCategory)
        .toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          context.w(16),
          context.h(14),
          context.w(16),
          context.h(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. الهيدر العلوي
            SavedLibraryHeader(
              onSettingsTap: () => _showComingSoonToast('Library Settings'),
            ),
            SizedBox(height: context.h(16)),

            // 2. البانر الترحيبي بالمجلد
            const SavedLibraryHeroBanner(),
            SizedBox(height: context.h(16)),

            // 3. شريط الفلاتر (Documents / Recordings / Chats)
            SavedCategoryTabs(
              selectedCategory: _selectedCategory,
              documentsCount: 8,
              recordingsCount: 3,
              chatsCount: 2,
              onCategorySelected: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            SizedBox(height: context.h(16)),

            // 4. قائمة العناصر المحفوظة حسب الفلتر المختار
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => SizedBox(height: context.h(12)),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return SavedItemCard(
                  item: item,
                  onViewTap: () => _showComingSoonToast('View: ${item.title}'),
                  onEditTap: () => _showComingSoonToast('Edit: ${item.title}'),
                  onShareTap: () => _showComingSoonToast('Share: ${item.title}'),
                  onExportOrDownloadTap: () => _showComingSoonToast(
                    item.isDownloadStyle
                        ? 'Download: ${item.title}'
                        : 'Export PDF: ${item.title}',
                  ),
                  onMoreTap: () => _showComingSoonToast('More Options'),
                );
              },
            ),
            SizedBox(height: context.h(18)),

            // 5. بانر الترقية السفلي
            UpgradePromoBanner(
              onUpgradeTap: () => _showComingSoonToast('Upgrade Plan'),
            ),
          ],
        ),
      ),
    );
  }
}
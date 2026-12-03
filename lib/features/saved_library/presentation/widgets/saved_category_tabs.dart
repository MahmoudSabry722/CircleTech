import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/saved_item_entity.dart';

class SavedCategoryTabs extends StatelessWidget {
  final SavedCategory selectedCategory;
  final int documentsCount;
  final int recordingsCount;
  final int chatsCount;
  final ValueChanged<SavedCategory> onCategorySelected;

  const SavedCategoryTabs({
    super.key,
    required this.selectedCategory,
    required this.documentsCount,
    required this.recordingsCount,
    required this.chatsCount,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _CategoryPill(
            icon: Icons.description_outlined,
            label: 'Documents ($documentsCount)',
            isSelected: selectedCategory == SavedCategory.documents,
            onTap: () => onCategorySelected(SavedCategory.documents),
          ),
          SizedBox(width: context.w(8)),
          _CategoryPill(
            icon: Icons.mic_none_rounded,
            label: 'Recordings ($recordingsCount)',
            isSelected: selectedCategory == SavedCategory.recordings,
            onTap: () => onCategorySelected(SavedCategory.recordings),
          ),
          SizedBox(width: context.w(8)),
          _CategoryPill(
            icon: Icons.chat_bubble_outline_rounded,
            label: 'Chats ($chatsCount)',
            isSelected: selectedCategory == SavedCategory.chats,
            onTap: () => onCategorySelected(SavedCategory.chats),
          ),
        ],
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryPill({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: context.w(14),
          vertical: context.h(10),
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
            colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
          )
              : null,
          color: isSelected ? null : const Color(0xFFEEF3FC),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : const Color(0xFFDCE6F7),
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: const Color(0xFF165DFF).withValues(alpha: 0.28),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: context.w(16),
              color: isSelected ? Colors.white : const Color(0xFF1E3A8A),
            ),
            SizedBox(width: context.w(6)),
            Text(
              label,
              maxLines: 1,
              style: TextStyle(
                fontSize: context.sp(12.5),
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
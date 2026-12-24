// Yönerge material.dart kullanımını istiyor (ekstra paket yok).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Kategoriye göre filtreleme için yatay çip listesi.
/// `null` seçimi "Tümü" anlamına gelir.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final List<String> categories;
  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final all = <String?>[null, ...categories];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: all.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = all[index];
          final isSelected = category == selected;
          return ChoiceChip(
            label: Text(category ?? 'Tümü'),
            selected: isSelected,
            labelStyle: TextStyle(
              fontFamily: 'Roboto',
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
            onSelected: (_) => onSelected(category),
          );
        },
      ),
    );
  }
}

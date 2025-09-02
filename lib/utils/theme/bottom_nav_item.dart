import 'dart:math' as math;
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Menü item modeli
class BottomNavItem {
  final IconData icon;
  final String label;

  const BottomNavItem({
    required this.icon,
    required this.label,
  });
}

/// Ortadaki “baklava” (+) butonu
class DiamondFAB extends StatelessWidget {
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Widget child;

  const DiamondFAB({
    super.key,
    required this.onPressed,
    this.backgroundColor = AppTheme.indigo,
    this.child = const Icon(Icons.add, color: Colors.white),
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: math.pi / 4, // 45° -> kareyi döndür, baklava görünümü
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7)
        ),
        child: child,
      ),
    );
  }
}

/// Alt nav bar (notch'lu, ortada FAB boşluğu, seçilince alt çizgi)
class CustomBottomNavBar extends StatelessWidget {
  final List<BottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  /// Ortada FAB için oyuk/boşluk ister misin?
  final bool centerGapForFab;

  /// Renkler
  final Color activeColor;
  final Color inactiveColor;
  final Color underlineColor;

  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onItemSelected,
    this.centerGapForFab = true,
    this.activeColor = AppTheme.indigo,
    this.inactiveColor = AppTheme.indigo,
    this.underlineColor = AppTheme.indigo,
  });

  @override
  Widget build(BuildContext context) {
    // Ortada FAB boşluğu istiyorsak: tam ortada spacer bırakalım
    final children = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      if (centerGapForFab && i == (items.length / 2).floor()) {
        children.add(const SizedBox(width: 48)); // notch/FAB için boşluk
      }
      children.add(_buildItem(items[i], i));
    }

    return BottomAppBar(
      shape: centerGapForFab ? const CircularNotchedRectangle() : null,
      notchMargin: centerGapForFab ? 8 : 0,
      elevation: 8,
      child: SizedBox(
        height: 75,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: children,
        ),
      ),
    );
  }

  Widget _buildItem(BottomNavItem data, int i) {
    final bool selected = i == currentIndex;
    final Color color = selected ? activeColor : inactiveColor;

    return InkWell(
      onTap: () => onItemSelected(i),
      child: SizedBox(
        width: 55,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(data.icon, color: color),
            const SizedBox(height: 5),
            Text(
              data.label,
              style: TextStyle(color: color, fontSize: 12),
            ),
            const SizedBox(height: 6),
            // Alt çizgi: sadece SEÇİLİNCE görünür
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: selected ? 2 : 0,
              width: 31,
              color: selected ? underlineColor : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

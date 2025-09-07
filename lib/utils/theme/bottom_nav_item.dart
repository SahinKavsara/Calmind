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

/// Ortadaki "baklava" (+) butonu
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
        child: Transform.rotate(
          angle: -math.pi / 4, // İçindeki ikonu ters döndür
          child: child,
      ),
    )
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
      elevation: 8,
      padding: EdgeInsets.zero, // Bu satırı ekle - padding'i sıfırla
      height: 75 ,// Safe area'yı manuel ekle
      child: Container(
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
              width: 48,
              color: selected ? underlineColor : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

// DAHA DA KÜÇÜK YÜKSEKLIK İSTERSEN BU VERSİYONU KULLAN
class CompactBottomNavBar extends StatelessWidget {
  final List<BottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onItemSelected;
  final bool centerGapForFab;
  final Color activeColor;
  final Color inactiveColor;
  final Color underlineColor;

  const CompactBottomNavBar({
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
    final children = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      if (centerGapForFab && i == (items.length / 2).floor()) {
        children.add(const SizedBox(width: 48));
      }
      children.add(_buildCompactItem(items[i], i));
    }

    return BottomAppBar(
      elevation: 8,
      padding: EdgeInsets.zero,
      height: 50, // Çok daha kompakt
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: children,
      ),
    );
  }

  Widget _buildCompactItem(BottomNavItem data, int i) {
    final bool selected = i == currentIndex;
    final Color color = selected ? activeColor : inactiveColor;

    return InkWell(
      onTap: () => onItemSelected(i),
      child: SizedBox(
        width: 55,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(data.icon, color: color, size: 20), // Icon boyutu küçült
            const SizedBox(height: 2), // Boşlukları azalt
            Text(
              data.label,
              style: TextStyle(color: color, fontSize: 10), // Font küçült
            ),
            const SizedBox(height: 2),
            // Alt çizgi
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: selected ? 2 : 0,
              width: 40, // Çizgi genişliği azalt
              color: selected ? underlineColor : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'breathing_technique_selection.dart';

/// Breathing1Page
/// ---------------------------------------------------------------------------
/// "Nefes Egzersizleri" ekranı.
/// - Home'daki "Nefes Egzersizi Yap" kartına tıklanınca açılır.
/// - Ekran yapısı görselle birebir yakın olacak şekilde tasarlandı.
/// - Mevcut fonksiyonelliği bozmadan sadece görünüm eklenmiştir.
/// - Apple HIG esintili tipografi, boşluk ve hiyerarşi kullanımı.
class Breathing1Page extends StatelessWidget {
  const Breathing1Page({super.key});

  // Bölüm başlıkları için ortak gradient arka plan
  LinearGradient get _cardGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppTheme.indigo,

          Color.fromARGB(
              179, 104, 127, 229) // AppTheme.indigo'dan daha açık bir ton
        ],
      );

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);

    // Debug print (kural gereği fonksiyon adını ekleyelim)
    // ignore: avoid_print
    print('[Breathing1Page.build]');

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // ignore: avoid_print
            print('[Breathing1Page.build] back');
            Navigator.of(context).maybePop();
          },
          icon: const Icon(Icons.arrow_circle_left_outlined,
              color: AppTheme.indigo, size: 38),
        ),
        title: Text(
          'Nefes Egzersizleri',
          style: styles.heading5Bold.copyWith(
              color: AppTheme.indigo,
              fontWeight: FontWeight.bold,
              fontSize: 28),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: Icon(Icons.search_rounded, color: AppTheme.indigo, size: 38),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // Üst açıklama başlığı
            Text(
              'Bir Egzersiz Türü Seç',
              style: styles.heading6Bold,
            ),
            const SizedBox(height: 12),

            // 4-7-8 Tekniği Kartı
            GestureDetector(
              onTap: () {
                // ignore: avoid_print
                print('[Breathing1Page.build] technique_card_tap: 4-7-8');
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const BreathingTechniqueSelectionPage(),
                  ),
                );
              },
              child: _TechniqueCard(
                gradient: _cardGradient,
                title: '4–7–8 Tekniği',
                description:
                    '4-7-8 tekniği, dört saniye boyunca burnundan nefes alıp yedi saniye tutarak ve sekiz saniye boyunca ağızdan nefes vererek parasempatik sinir sistemini aktive eden, kaygıyı ve stresi azaltan, uykuya geçişi kolaylaştıran kontrollü bir solunum egzersizidir.',
                steps: const [
                  _TechniqueStep(
                      icon: Icons.arrow_downward,
                      label: 'Nefes Al',
                      sub: '4 Saniye'),
                  _TechniqueStep(
                      icon: Icons.pause_circle_outline_rounded,
                      label: 'Nefesini Tut',
                      sub: '7 Saniye'),
                  _TechniqueStep(
                      icon: Icons.north_rounded,
                      label: 'Nefes Ver',
                      sub: '8 Saniye'),
                  _TechniqueStep(
                      icon: Icons.autorenew_rounded,
                      label: 'Tekrar Et',
                      sub: ''),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 4-4-4-4 (Kutu) Tekniği Kartı
            GestureDetector(
              onTap: () {
                // ignore: avoid_print
                print('[Breathing1Page.build] technique_card_tap: 4-4-4-4');
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const BreathingTechniqueSelectionPage(),
                  ),
                );
              },
              child: _TechniqueCard(
                gradient: _cardGradient,
                title: '4–4–4–4 (Kutu) Tekniği',
                description:
                    'Kutu tekniği 4 saniye boyunca nefes alma, 4 saniye nefesi tutma, 4 saniye boyunca nefesi verme ve tekrar 4 saniye nefesi tutma döngüsünden oluşan bir solunum tekniğidir. Bu yöntem, düzenli ve eşit süreli nefes döngüleriyle zihinsel dinginlik sağlar, stresi azaltır, kalp ritmini dengelemeye yardımcı olur.',
                steps: const [
                  _TechniqueStep(
                      icon: Icons.arrow_downward,
                      label: 'Nefes Al',
                      sub: '4 Saniye'),
                  _TechniqueStep(
                      icon: Icons.pause_circle_outline_rounded,
                      label: 'Nefesini Tut',
                      sub: '4 Saniye'),
                  _TechniqueStep(
                      icon: Icons.arrow_upward,
                      label: 'Nefes Ver',
                      sub: '4 Saniye'),
                  _TechniqueStep(
                      icon: Icons.access_time_rounded,
                      label: 'Bekle',
                      sub: '4 Saniye'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Başla butonu
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  // ignore: avoid_print
                  print('[Breathing1Page.build] start_exercise_tap');
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BreathingTechniqueSelectionPage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.indigo,
                  foregroundColor: AppTheme.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'Nefes Egzersizine Başla',
                  style: styles.heading6Bold.copyWith(color: AppTheme.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Küçük, yeniden kullanılabilir teknik kartı bileşeni.
class _TechniqueCard extends StatelessWidget {
  const _TechniqueCard({
    required this.gradient,
    required this.title,
    required this.description,
    required this.steps,
  });

  final LinearGradient gradient;
  final String title;
  final String description;
  final List<_TechniqueStep> steps;

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kart başlığı
          Text(
            title,
            style: styles.heading6Bold.copyWith(color: AppTheme.black),
          ),
          const SizedBox(height: 8),
          Divider(color: AppTheme.black.withOpacity(0.6), thickness: 1),
          const SizedBox(height: 4),
          // Açıklama metni
          Text(
            description,
            style: styles.body2Regular.copyWith(
              color: AppTheme.black.withOpacity(0.95),
            ),
          ),
          const SizedBox(height: 12),
          // Adım ikonları ve etiketleri
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: steps
                  .map((e) => Expanded(
                        child: _StepItem(step: e),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Adım modelini tutan basit sınıf
class _TechniqueStep {
  const _TechniqueStep(
      {required this.icon, required this.label, required this.sub});
  final IconData icon;
  final String label;
  final String sub;
}

/// Tek adımı görselleştiren mini bileşen
class _StepItem extends StatelessWidget {
  const _StepItem({required this.step});

  final _TechniqueStep step;

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: Icon(step.icon, color: AppTheme.black, size: 38),
        ),
        const SizedBox(height: 8),
        Text(
          step.label,
          textAlign: TextAlign.center,
          style: styles.captionBold.copyWith(color: AppTheme.black),
        ),
        if (step.sub.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            step.sub,
            textAlign: TextAlign.center,
            style: styles.captionRegular.copyWith(
              color: AppTheme.white.withOpacity(0.9),
            ),
          ),
        ] else ...[
          const SizedBox(height: 2),
          Text(
            step.sub,
            textAlign: TextAlign.center,
            style: styles.captionRegular.copyWith(color: AppTheme.black),
          ),
        ],
      ],
    );
  }
}

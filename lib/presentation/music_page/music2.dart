import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MusicDetailPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle; // ör: "Rahatlama • 20 Dakika"

  const MusicDetailPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Detail: status bar ikonları beyaz (light)
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        // ÜST APP BAR (gradient + beyaz ikon/metin)
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFF687FE5),
          systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
          ),
          foregroundColor: Colors.white,
          centerTitle: true,
          title: Padding(
            // başlığı üstten "bir tık" aşağı aldım
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontFamily: 'DM Sans',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.more_vert, color: Colors.white),
            ),
          ],
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          flexibleSpace: const _DetailGradientBg(), // AppBar da alttaki renkte
        ),

        // ALT NAVBAR
        bottomNavigationBar: const _DetailBottomNav(),

        // GÖVDE
        body: LayoutBuilder(
          builder: (context, constraints) {
            final maxContentWidth =
                constraints.maxWidth >= 600 ? 600.0 : constraints.maxWidth;

            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(0.00, 0.05),
                  end: Alignment(1.00, 1.00),
                  colors: [Color(0xFF687FE5), Color(0xA3687FE5)],
                ),
              ),
              child: SafeArea(
                top: false, // AppBar üstü zaten Safe
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxContentWidth),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // ORTA KART
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Column(
                              children: [
                                AspectRatio(
                                  aspectRatio: 343 / 253,
                                  child: LayoutBuilder(
                                    // büyürken bulanıklaşmayı azalt: DPR’a göre cache boyutu + yüksek kalite filtre
                                    builder: (ctx, box) {
                                      final dpr =
                                          MediaQuery.of(ctx).devicePixelRatio;
                                      final targetW = box.maxWidth;
                                      final targetH = targetW * (253 / 343);
                                      return Image.asset(
                                        imagePath,
                                        fit: BoxFit.cover,
                                        filterQuality: FilterQuality.high,
                                        cacheWidth: (targetW * dpr).round(),
                                        cacheHeight: (targetH * dpr).round(),
                                      );
                                    },
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  color: const Color(0xFF333333),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 14),
                                  child: Column(
                                    children: [
                                      Text(
                                        title,
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontFamily: 'DM Sans',
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        subtitle,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontFamily: 'DM Sans',
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // PROGRESS + ZAMANLAR
                          const _ResponsivePlayerProgress(),

                          const SizedBox(height: 16),

                          // PLAYER KONTROLLERİ (10sn geri/ileri eklendi)
                          const _ResponsivePlayerControls(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// AppBar arkasındaki gradient — "üst taraf da alttaki renkte"
class _DetailGradientBg extends StatelessWidget {
  const _DetailGradientBg();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00, 0.05),
          end: Alignment(1.00, 1.00),
          colors: [Color(0xFF687FE5), Color(0xA3687FE5)],
        ),
      ),
    );
  }
}

/// Responsive ilerleme çubuğu + süreler
class _ResponsivePlayerProgress extends StatefulWidget {
  const _ResponsivePlayerProgress();

  @override
  State<_ResponsivePlayerProgress> createState() =>
      _ResponsivePlayerProgressState();
}

class _ResponsivePlayerProgressState extends State<_ResponsivePlayerProgress> {
  double _value = 0.35;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 8,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            overlayShape: SliderComponentShape.noOverlay,
            inactiveTrackColor: Colors.white,
            activeTrackColor: const Color(0xFF333333),
            thumbColor: const Color(0xFF333333),
          ),
          child: Slider(
            min: 0,
            max: 1,
            value: _value,
            onChanged: (v) => setState(() => _value = v),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              '3:54',
              style: TextStyle(
                color: Color(0xFF333333),
                fontSize: 12,
                fontFamily: 'DM Sans',
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '15:10',
              style: TextStyle(
                color: Color(0xFF333333),
                fontSize: 12,
                fontFamily: 'DM Sans',
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Responsive player kontrol tuşları
class _ResponsivePlayerControls extends StatelessWidget {
  const _ResponsivePlayerControls();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final big = w > 360;
    final iconSize = big ? 48.0 : 28.0;
    final playSize = big ? 56.0 : 42.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 10 sn geri
        IconButton(
          iconSize: iconSize,
          icon: const Icon(Icons.replay_10, color: Colors.white),
          onPressed: () {
            // TODO: 10 sn geri alma aksiyonu
          },
        ),
        const SizedBox(width: 6),

        // önceki
        IconButton(
          iconSize: iconSize,
          icon: const Icon(Icons.skip_previous, color: Colors.white),
          onPressed: () {
            // TODO: önceki içerik
          },
        ),
        const SizedBox(width: 6),

        // play/pause
        IconButton(
          iconSize: playSize,
          icon: const Icon(Icons.play_arrow, color: Colors.white),
          onPressed: () {
            // TODO: oynat/durdur
          },
        ),
        const SizedBox(width: 6),

        // sonraki
        IconButton(
          iconSize: iconSize,
          icon: const Icon(Icons.skip_next, color: Colors.white),
          onPressed: () {
            // TODO: sonraki içerik
          },
        ),
        const SizedBox(width: 6),

        // 10 sn ileri
        IconButton(
          iconSize: iconSize,
          icon: const Icon(Icons.forward_10, color: Colors.white),
          onPressed: () {
            // TODO: 10 sn ileri sarma
          },
        ),
      ],
    );
  }
}

/// Detay sayfasına özel bottom nav
class _DetailBottomNav extends StatelessWidget {
  const _DetailBottomNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            width: 1,
            color: Colors.black.withOpacity(0.13),
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 4,
            offset: Offset(0, -1),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            _DetailNavItem(
                label: 'Anasayfa',
                isActive: false,
                iconData: Icons.home_outlined),
            _DetailNavItem(
                label: 'Modum', isActive: false, iconData: Icons.mood_outlined),
            _DetailCenterCTA(),
            _DetailNavItem(
                label: 'Topluluk',
                isActive: false,
                iconData: Icons.groups_outlined),
            _DetailNavItem(
                label: 'Profil',
                isActive: false,
                iconData: Icons.person_outline),
          ],
        ),
      ),
    );
  }
}

class _DetailNavItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final IconData iconData;

  const _DetailNavItem({
    required this.label,
    required this.isActive,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? const Color(0xFF687FE5) : const Color(0xB2687FE5);
    return SizedBox(
      width: 64,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(iconData, color: color, size: 24),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailCenterCTA extends StatelessWidget {
  const _DetailCenterCTA();

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.79,
      child: Container(
        width: 76,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFF687FE5),
          borderRadius: BorderRadius.circular(7),
          boxShadow: const [
            BoxShadow(
              color: Color(0x82687FE5),
              blurRadius: 12,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Center(
          child: Transform.rotate(
            angle: -0.79,
            child: const SizedBox(
              width: 18,
              height: 16,
              child: Icon(Icons.play_arrow, color: Colors.white, size: 16),
            ),
          ),
        ),
      ),
    );
  }
}

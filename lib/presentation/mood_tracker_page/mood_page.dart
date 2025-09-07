// lib/mood_page.dart
import 'dart:async';
import 'dart:math' as math;
import 'package:calmind/presentation/home_page/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';

// HomeScreen'deki alt bar için gerekenler
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:calmind/presentation/mood_tracker_page/moodtracker2.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  // Ana renk (X butonu vs.)
  static const Color kBg = Color(0xFF687FE5);

  // Alt padding
  static const double kBodyBottomPadding = 40.0;

  // Üst bar
  static const double kOuterHeight = 64;
  static const double kOuterTop = 2;
  static const double kOuterPadH = 24;
  static const double kOuterPadV = 12;

  // İç öğeler
  static const double kRowH = 24;
  static const double kInnerGap = 6;
  static const double kIconSize = 18;

  // X düğmesi (runtime’da ölçeklenecek)
  static const double kCloseBox = 36.0;
  static const double kCloseIcon = 20.0;

  // Tipografi
  static const double kFont14 = 14;
  static const FontWeight kW700 = FontWeight.w700;

  // Başlık / Alt başlık
  static const double kTitleH = 39;
  static const double kTitleTopGap = 6;
  static const double kSubH = 18;
  static const double kSubTopGap = 2;

  // Etiket
  static const double kEmojiLabelH = 26;
  static const double kEmojiLabelTopGap = 8;

  // Tarih & Saat (UTC+3)
  late String _dateText;
  late String _timeText;
  Timer? _timer;

  // Seçili duygu
  String _selectedMood = 'cokmutlu';
  static const List<String> kMoodOrder = [
    'cokuzgun', 'uzgun', 'orta', 'mutlu', 'cokmutlu'
  ];
  int _prevMoodIndex = 4;

  // 1-2-3 seviye (default 1)
  int _selectedLevel = 1;

  // Bottom nav (Modum seçili)
  int _index = 1;
  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];

  // ----- WebP asset haritaları -----
  final Map<String, String> moodAssetSmall = const {
    'orta': 'assets/emojis/webp/orta_small.webp',
    'cokmutlu': 'assets/emojis/webp/cokmutlu_small.webp',
    'cokuzgun': 'assets/emojis/webp/cokuzgun_small.webp',
    'mutlu': 'assets/emojis/webp/mutlu_small.webp',
    'uzgun': 'assets/emojis/webp/uzgun_small.webp',
  };

  final Map<String, String> moodAssetLarge = const {
    'orta': 'assets/emojis/webp/orta_large.webp',
    'cokmutlu': 'assets/emojis/webp/cokmutlu_large.webp',
    'cokuzgun': 'assets/emojis/webp/cokuzgun_large.webp',
    'mutlu': 'assets/emojis/webp/mutlu_large.webp',
    'uzgun': 'assets/emojis/webp/uzgun_large.webp',
  };

  // Etiket metinleri
  final Map<String, String> moodTitle = const {
    'cokuzgun': 'ÇOK MUTSUZ',
    'uzgun': 'MUTSUZ',
    'orta': 'ORTA',
    'mutlu': 'MUTLU',
    'cokmutlu': 'ÇOK MUTLU',
  };

  // Buton metinleri
  final Map<String, String> moodToSentence = const {
    'cokuzgun': 'Çok Mutsuz Hissediyorum',
    'uzgun': 'Mutsuz Hissediyorum',
    'orta': 'Normal Hissediyorum',
    'mutlu': 'Mutlu Hissediyorum',
    'cokmutlu': 'Çok Mutlu Hissediyorum',
  };

  // ---------- Responsive yardımcıları ----------
  double _screenW(BuildContext c) => MediaQuery.of(c).size.width;
  double _scale(BuildContext c) => (_screenW(c) / 390.0).clamp(0.9, 1.2);
  double _fs(BuildContext c, double base) => base * _scale(c);
  double _capTS(BuildContext c, [double max = 1.2]) =>
      math.min(MediaQuery.textScaleFactorOf(c), max);
  // --------------------------------------------

  @override
  void initState() {
    super.initState();

    // Android sistem çubuklarını şeffaf yap
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
    ));

    _tickNowTR();
    _scheduleMinuteAligned();

    // Görselleri önbelleğe al
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final p in [...moodAssetSmall.values, ...moodAssetLarge.values]) {
        precacheImage(AssetImage(p), context);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  DateTime _nowTR() => DateTime.now().toUtc().add(const Duration(hours: 3));

  void _tickNowTR() {
    final now = _nowTR();
    _dateText = 'Bugün, ${_formatDateTr(now)}';
    _timeText = _formatHHmm(now);
    if (mounted) setState(() {});
  }

  void _scheduleMinuteAligned() {
    final nowLocal = DateTime.now();
    final msToNextMinute =
        60000 - (nowLocal.second * 1000 + nowLocal.millisecond);
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: msToNextMinute), () {
      if (!mounted) return;
      _tickNowTR();
      _timer = Timer.periodic(const Duration(minutes: 1), (_) {
        if (!mounted) return;
        _tickNowTR();
      });
    });
  }

  String _formatHHmm(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(dt.hour)}:${two(dt.minute)}';
  }

  String _formatDateTr(DateTime dt) {
    const months = [
      'Ocak','Şubat','Mart','Nisan','Mayıs','Haziran',
      'Temmuz','Ağustos','Eylül','Ekim','Kasım','Aralık'
    ];
    return '${dt.day} ${months[dt.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;

    // Alt panel boyutları
    final bottomBoxW = screenW * 0.90;
    final targetGaugeH = bottomBoxW * 0.52; // ↑ 0.45 → 0.52 (gauge büyüdü)
    // selectorH & buttonH runtime ölçekli + clamp
    const double _selectorBase = 50.0;
    const double _buttonBase = 56.0;
    final double selectorH = (_selectorBase * _scale(context)).clamp(44.0, 64.0);
    final double buttonH   = (_buttonBase   * _scale(context)).clamp(48.0, 72.0);
    const gap1 = 12.0;
    const gap2 = 10.0;
    final bottomBoxH = targetGaugeH + gap1 + selectorH + gap2 + buttonH;

    // Emoji boyutu ekran genişliğine göre (tasarım oranı korunarak)
    final double emojiW = (screenW * 0.55).clamp(150.0, 240.0); // ↑ 0.46 → 0.54
    final double emojiH = (emojiW * 0.78).clamp(130.0, 200.0);

    return SafeArea(child:  Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Container(
        // Figma gradient: 168deg, #687FE5 → #91A2EA
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.2, -1.0),
            end: Alignment(-0.2, 1.0),
            colors: [Color(0xFF687FE5), Color(0xFF91A2EA)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double screenW = constraints.maxWidth;
              final double screenH = constraints.maxHeight;

              // Üst yerleşimler
              final double titleTop = kOuterTop + kOuterHeight + kTitleTopGap;
              final double titleW = screenW * 0.9;
              final double subW = screenW * 0.9;

              // Emoji pozisyonu (dinamik H kullanarak)
              final double emojiTop = titleTop + kTitleH + kSubH + 4;
              final double emojiLeft = (screenW - emojiW) / 2;

              // Etiketi biraz yukarı taşı (büyük emojinin altına)
              final double labelLift = emojiH * 0.14; // ↑ 0.12 → 0.14
              final double emojiLabelTop = emojiTop + emojiH - labelLift;
              final double emojiLabelW = screenW * 0.8;
              final double emojiLabelLeft = (screenW - emojiLabelW) / 2;

              // Alt panel pozisyonu
              final double bottomBoxTop = emojiLabelTop + kEmojiLabelH + 10; // +4px

              // Toplam content yüksekliği (hafif clamp ile)
              final double contentHeight = bottomBoxTop + bottomBoxH + 20;
              final double minContentHeight = screenH - kBodyBottomPadding - 60;
              final double finalContentHeight =
              contentHeight.clamp(minContentHeight, screenH * 1.8);

              // Close buton dokunma alanını da ölçekle
              final double closeBox = (kCloseBox * _scale(context)).clamp(36.0, 48.0);
              final double iconSize = (kIconSize * _scale(context)).clamp(16.0, 22.0);

              return SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: kBodyBottomPadding + MediaQuery.of(context).padding.bottom,
                ),
                child: SizedBox(
                  height: finalContentHeight,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      // ===== ÜST BAR =====
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: kOuterTop),
                          child: SizedBox(
                            width: screenW,
                            height: kOuterHeight,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: kOuterPadH, vertical: kOuterPadV),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Sol: X
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: SizedBox(
                                      width: closeBox,
                                      height: closeBox,
                                      child: InkWell(
                                        customBorder: const CircleBorder(),
                                        onTap: () {
                                          if (Navigator.canPop(context)) {
                                            Navigator.pop(context);
                                          }
                                        },
                                        child: const Center(
                                          child: Icon(Icons.arrow_back_rounded,
                                              size: 28, color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Orta: Tarih + takvim
                                  Center(
                                    child: SizedBox(
                                      height: kRowH,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _dateText,
                                            style:
                                              AppTextStyles.of(context).bodyBold.copyWith(color: Colors.white),

                                          ),
                                          const SizedBox(width: kInnerGap),
                                          Iconify(
                                            Mdi.calendar_outline,
                                            size: 24,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Sağ: Saat + saat ikonu
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: SizedBox(
                                      height: kRowH,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _timeText,
                                            textScaleFactor: _capTS(context),
                                            style: TextStyle(
                                              fontFamily: 'DM Sans',
                                              fontSize: _fs(context, kFont14),
                                              fontWeight: kW700,
                                              color: Colors.white,
                                              height: 1.0,
                                              letterSpacing: .2,
                                            ),
                                          ),
                                          const SizedBox(width: kInnerGap),
                                          Iconify(Mdi.clock_outline,
                                              size: 24, color: Colors.white),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // ===== /ÜST BAR =====

                      // BAŞLIK
                      Positioned(
                        top: titleTop,
                        left: (screenW - titleW) / 2,
                        child: SizedBox(
                          width: titleW,
                          height: kTitleH,
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Günlük Duygu Takibi',
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                textScaleFactor: _capTS(context),
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontSize: _fs(context, 30),
                                  fontWeight: kW700,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ALT METİN
                      Positioned(
                        top: titleTop + kTitleH + kSubTopGap,
                        left: (screenW - subW) / 2,
                        child: SizedBox(
                          width: subW,
                          height: kSubH,
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Bugün nasıl hissediyorsun?',
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                textScaleFactor: _capTS(context),
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontWeight: FontWeight.w700,
                                  fontSize: _fs(context, 14),
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ANA EMOJI - Image.asset (WebP)
                      Positioned(
                        top: emojiTop,
                        left: emojiLeft,
                        child: SizedBox(
                          width: emojiW,
                          height: emojiH,
                          child: Center(
                            child: Image.asset(
                              moodAssetLarge[_selectedMood]!,
                              width: 110,
                              height: 110,
                              fit: BoxFit.contain,
                              semanticLabel: moodTitle[_selectedMood],
                            ),
                          ),
                        ),
                      ),

                      // DİNAMİK ETİKET (büyük emojinin hemen altında)
                      Positioned(
                        top: emojiLabelTop,
                        left: emojiLabelLeft,
                        child: SizedBox(
                          width: emojiLabelW,
                          height: kEmojiLabelH,
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                moodTitle[_selectedMood] ?? '',
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                textScaleFactor: _capTS(context),
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontWeight: FontWeight.w700,
                                  fontSize: _fs(context, 18),
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ALT PANEL
                      Positioned(
                        top: bottomBoxTop,
                        left: (screenW - bottomBoxW) / 2,
                        child: SizedBox(
                          width: bottomBoxW,
                          height: bottomBoxH,
                          child: MoodPanel(
                            targetGaugeHeightByWidth: 0.52, // ↑ gauge büyüdü
                            fixedSelectorHeight: selectorH,
                            fixedButtonHeight: buttonH,
                            extraSelectorTop: 18, // ↓ 1–2–3 daha aşağı
                            extraButtonTop: 16,   // ↓ buton daha aşağı
                            selectorWidthFrac: 0.85,
                            shiftFrac: 0.0,
                            selectedMood: _selectedMood,
                            fromIndex: _prevMoodIndex,
                            moodAssets: moodAssetSmall, // küçük emojiler
                            onMoodSelected: (m) => setState(() {
                              _prevMoodIndex = kMoodOrder.indexOf(_selectedMood);
                              _selectedMood = m;
                            }),
                            level: _selectedLevel,
                            onLevelChange: (lvl) =>
                                setState(() => _selectedLevel = lvl),
                            rightShiftFrac: 0.0,
                            buttonText:
                            moodToSentence[_selectedMood] ?? 'Seçim yapın',
                            onSubmit: () {
                              setState(() => _selectedLevel = 2);
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const MoodTracker2()),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),

      floatingActionButton: HeroMode(
        enabled: false,
        child: DiamondFAB(
          onPressed: () => debugPrint("Plus tapped"),
        ),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavBar(
        items: _items,
        currentIndex: _index,
        onItemSelected: (i) => setState(() => _index = i),
        centerGapForFab: true,
        activeColor: AppTheme.indigo,
        inactiveColor: AppTheme.indigo.withOpacity(0.40),
        underlineColor: AppTheme.indigo,
      ),

    )
    );

  }
}

/// Alt panel: gauge + 1–2–3 + buton
class MoodPanel extends StatelessWidget {
  final String selectedMood;
  final int fromIndex;
  final Map<String, String> moodAssets;
  final double shiftFrac;
  final double rightShiftFrac;
  final double extraSelectorTop;
  final double extraButtonTop;
  final double selectorWidthFrac;
  final double? fixedSelectorHeight;
  final double? fixedButtonHeight;
  final double targetGaugeHeightByWidth;
  final ValueChanged<String> onMoodSelected;
  final int level;
  final ValueChanged<int> onLevelChange;
  final String buttonText;
  final VoidCallback onSubmit;

  const MoodPanel({
    super.key,
    required this.selectedMood,
    required this.fromIndex,
    required this.moodAssets,
    required this.shiftFrac,
    required this.onMoodSelected,
    required this.level,
    required this.onLevelChange,
    required this.rightShiftFrac,
    required this.buttonText,
    required this.onSubmit,
    this.extraSelectorTop = 0,
    this.extraButtonTop = 0,
    this.selectorWidthFrac = 1.0,
    this.fixedSelectorHeight,
    this.fixedButtonHeight,
    this.targetGaugeHeightByWidth = 0.45,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;

        double gaugeH = w * targetGaugeHeightByWidth;

        // Selector/Button yükseklikleri parent’tan geliyor ama yine de güvenli clamp
        double selectorH = (fixedSelectorHeight ?? 50.0);
        double buttonH   = (fixedButtonHeight   ?? 56.0);
        selectorH = selectorH.clamp(44.0, 64.0);
        buttonH   = buttonH.clamp(48.0, 72.0);

        // ↑ Aralıkları büyüttük (üstte de artırılmıştı)
        double gap1 = 12.0 + extraSelectorTop;
        double gap2 = 10.0 + extraButtonTop;

        // Toplam hedef
        double total = gaugeH + gap1 + selectorH + gap2 + buttonH;

        // Yükseklik uyarlaması
        if (total > h) {
          double overflow = total - h;
          if (overflow > 0 && gap1 > 8.0) {
            final cut = math.min(overflow, gap1 - 8.0);
            gap1 -= cut; overflow -= cut;
          }
          if (overflow > 0 && gap2 > 6.0) {
            final cut = math.min(overflow, gap2 - 6.0);
            gap2 -= cut; overflow -= cut;
          }
          if (overflow > 0) {
            final cut = math.min(overflow, gaugeH * 0.2);
            gaugeH -= cut; overflow -= cut;
          }
          if (overflow > 0 && buttonH > 48.0) {
            final cut = math.min(overflow, buttonH - 48.0);
            buttonH -= cut;
          }
        }

        return Column(
          children: [
            SizedBox(
              width: w,
              height: gaugeH,
              child: MoodGauge(
                selectedMood: selectedMood,
                fromIndex: fromIndex,
                moodAssets: moodAssets,
                shiftFrac: shiftFrac,
                onMoodSelected: onMoodSelected,
              ),
            ),
            SizedBox(height: gap1),
            SizedBox(
              width: w,
              height: selectorH,
              child: Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: w * selectorWidthFrac,
                  height: selectorH,
                  child: LevelSelector(
                    level: level,
                    onLevelChange: onLevelChange,
                  ),
                ),
              ),
            ),
            SizedBox(height: gap2),
            SizedBox(
              width: w,
              height: buttonH,
              child: ElevatedButton(
                onPressed: onSubmit,
                style: ElevatedButton.styleFrom(
                  elevation: 3,
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF2E3A8C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  minimumSize: Size.fromHeight(buttonH),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    buttonText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      height: 1.0,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Gauge (yarım daire + emojiler + ibre)
class MoodGauge extends StatelessWidget {
  final String selectedMood;
  final int fromIndex;
  final Map<String, String> moodAssets;
  final double shiftFrac;
  final ValueChanged<String>? onMoodSelected;

  const MoodGauge({
    super.key,
    required this.selectedMood,
    required this.fromIndex,
    required this.moodAssets,
    this.shiftFrac = 0.0,
    this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    const order = _MoodPageState.kMoodOrder;

    return LayoutBuilder(
      builder: (context, c) {
        final size = Size(c.maxWidth, c.maxHeight);
        final stroke = size.width * 0.18;        // ↑ 0.14 → 0.16 (şerit kalın)
        final bottomMargin = size.width * 0.08;  // aynı
        final emojiSize = size.width * 0.18;     // ↑ 0.15 → 0.18 (küçük emoji büyük)

        int selectedIndex = order.indexOf(selectedMood);
        if (selectedIndex < 0) selectedIndex = 4;

        const segmentColors = <Color>[
          Color(0xFFF25555),
          Color(0xFFFF8A4F),
          Color(0xFFFFD166),
          Color(0xFFB7E66A),
          Color(0xFF6BDD71),
        ];

        final shiftX = size.width * shiftFrac;

        final double beginIdx = fromIndex.toDouble();
        final double endIdx = selectedIndex.toDouble();

        final gauge = TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          tween: Tween<double>(begin: beginIdx, end: endIdx),
          builder: (context, animIndex, _) {
            return CustomPaint(
              size: size,
              painter: _GaugePainter(
                segmentColors: segmentColors,
                stroke: stroke,
                bottomMargin: bottomMargin,
                selectedIndexT: animIndex,
                shiftX: shiftX,
              ),
            );
          },
        );

        // Emojiler
        final cx = size.width / 2 + shiftX;
        final cy = size.height - bottomMargin;

        double r = math.min(
          math.min(cx, size.width - cx) - stroke / 2,
          size.height - bottomMargin - stroke / 2,
        );
        if (r.isNaN || r.isInfinite || r < 0) r = 0;

        final step = math.pi / 5;
        final emojiR = r;

        final List<Widget> emojis = [];
        for (int i = 0; i < 5; i++) {
          final angle = math.pi + (i + 0.5) * step;
          final ex = cx + emojiR * math.cos(angle);
          final ey = cy + emojiR * math.sin(angle);

          final mood = order[i];
          final asset = moodAssets[mood] ?? moodAssets['mutlu']!;
          final bool isSelected = i == selectedIndex;
          final double sizePx = isSelected ? emojiSize * 1.12 : emojiSize;

          // İnce beyaz çember + emoji
          const circleScale = 0.66;
          const imgScale = 0.60;

          emojis.add(Positioned(
            left: ex - sizePx / 2,
            top: ey - sizePx / 2,
            child: GestureDetector(
              onTap: () => onMoodSelected?.call(mood),
              child: SizedBox(
                width: sizePx,
                height: sizePx,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: sizePx * circleScale,
                      height: sizePx * circleScale,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        color: Colors.transparent,
                      ),
                    ),
                    Image.asset(
                      asset,
                      width: sizePx * imgScale,
                      height: sizePx * imgScale,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
            ),
          ));
        }

        return Stack(
          clipBehavior: Clip.none,
          children: [
            gauge,
            ...emojis,
          ],
        );
      },
    );
  }
}

/// 1-2-3 Level Selector — çizgi iki parça, 2-3 tıklanamaz
class LevelSelector extends StatelessWidget {
  final int level; // 1..3
  final ValueChanged<int> onLevelChange;

  const LevelSelector({
    super.key,
    required this.level,
    required this.onLevelChange,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final double w = c.maxWidth;
      final double h = c.maxHeight;

      // Dokunma hedefi min 48dp
      final double dotSize = (h * 0.86).clamp(48.0, 56.0);
      final double r = dotSize / 2;
      final double cy = h / 2;

      // Merkez x koordinatları
      final double cx1 = r;        // sol
      final double cx2 = w / 2;    // orta
      final double cx3 = w - r;    // sağ

      // Çizgi kalınlığı
      const double lineH = 2.0;
      final Color lineColor = Colors.white.withOpacity(0.55);

      return SizedBox(
        width: w,
        height: h,
        child: Stack(
          children: [
            // Sol segment: 1'in sağından 2'nin soluna
            Positioned(
              left: cx1 + r,
              top: cy - lineH / 2,
              width: (cx2 - r) - (cx1 + r),
              height: lineH,
              child: DecoratedBox(decoration: BoxDecoration(color: lineColor)),
            ),
            // Sağ segment: 2'nin sağından 3'ün soluna
            Positioned(
              left: cx2 + r,
              top: cy - lineH / 2,
              width: (cx3 - r) - (cx2 + r),
              height: lineH,
              child: DecoratedBox(decoration: BoxDecoration(color: lineColor)),
            ),

            // Nokta 1 (tıklanabilir)
            Positioned(
              left: cx1 - r,
              top: cy - r,
              child: _NumberDot(
                number: 1,
                size: dotSize,
                selected: level == 1,
                enabled: true,
                onTap: () => onLevelChange(1),
              ),
            ),
            // Nokta 2 (tıklanamaz)
            Positioned(
              left: cx2 - r,
              top: cy - r,
              child: _NumberDot(
                number: 2,
                size: dotSize,
                selected: level == 2,
                enabled: false,
                onTap: null,
              ),
            ),
            // Nokta 3 (tıklanamaz)
            Positioned(
              left: cx3 - r,
              top: cy - r,
              child: _NumberDot(
                number: 3,
                size: dotSize,
                selected: level == 3,
                enabled: false,
                onTap: null,
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _NumberDot extends StatelessWidget {
  final int number;
  final double size;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;

  const _NumberDot({
    required this.number,
    required this.size,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Renk mantığı:
    // - Seçili (yalnızca 1): dolgu #687FE5, text beyaz, kenarlık beyaz
    // - Seçili değil (2 ve 3): dolgu beyaz, text #687FE5, kenarlık #687FE5
    final Color fill = selected ? const Color(0xFF687FE5) : Colors.white;
    final Color textColor = selected ? Colors.white : const Color(0xFF687FE5);
    final Color borderColor = selected ? Colors.white : const Color(0xFF687FE5);
    final double borderWidth = selected ? 3 : 2;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null, // 2 ve 3 tıklanamaz
        customBorder: const CircleBorder(),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fill,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: borderWidth),
            boxShadow: selected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ]
                : null,
          ),
          child: Text(
            '$number',
            textScaleFactor: math.min(MediaQuery.textScaleFactorOf(context), 1.2),
            style: TextStyle(
              fontFamily: 'DM Sans',
              fontSize: size * 0.42,
              fontWeight: FontWeight.w700,
              color: textColor,
              height: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

/// Painter — yarım daire + ibre
class _GaugePainter extends CustomPainter {
  final List<Color> segmentColors;
  final double stroke;
  final double bottomMargin;
  final double selectedIndexT; // 0..4
  final double shiftX;

  _GaugePainter({
    required this.segmentColors,
    required this.stroke,
    required this.bottomMargin,
    required this.selectedIndexT,
    required this.shiftX,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2 + shiftX;
    final cy = size.height - bottomMargin;
    final center = Offset(cx, cy);

    double r = math.min(
      math.min(cx, size.width - cx) - stroke / 2,
      size.height - bottomMargin - stroke / 2,
    );
    if (r.isNaN || r.isInfinite || r < 0) r = 0;

    final rect = Rect.fromCircle(center: center, radius: r);
    final step = math.pi / segmentColors.length;

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt
      ..strokeWidth = stroke;

    // Gauge segmentleri
    for (int i = 0; i < segmentColors.length; i++) {
      arcPaint.color = segmentColors[i];
      final start = math.pi + i * step;
      canvas.drawArc(rect, start, step, false, arcPaint);
    }

    // İbre
    final theta = math.pi + (selectedIndexT + 0.5) * step;
    final tipR = r - stroke * 0.50;
    final baseR = stroke * 0.38;
    const spread = 0.80;

    final p1 = Offset(
      cx + baseR * math.cos(theta - spread),
      cy + baseR * math.sin(theta - spread),
    );
    final p2 = Offset(
      cx + tipR * math.cos(theta),
      cy + tipR * math.sin(theta),
    );
    final p3 = Offset(
      cx + baseR * math.cos(theta + spread),
      cy + baseR * math.sin(theta + spread),
    );

    final pointerPath = Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(p3.dx, p3.dy)
      ..close();

    final pointerPaint = Paint()..color = Colors.black.withOpacity(0.7);
    canvas.drawPath(pointerPath, pointerPaint);

    // Merkez düğme
    final knobOuter = Paint()..color = Colors.white;
    final knobInner = Paint()..color = const Color(0xFFFFD85F);
    canvas.drawCircle(center, stroke * 0.40, knobOuter);
    canvas.drawCircle(center, stroke * 0.36, knobInner);
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) {
    return old.segmentColors != segmentColors ||
        old.stroke != stroke ||
        old.bottomMargin != bottomMargin ||
        old.selectedIndexT != selectedIndexT ||
        old.shiftX != shiftX;
  }
}

/// Ortadaki elmas FAB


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
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:calmind/presentation/mood_tracker_page/moodtracker2.dart';

// ScreenUtil (varsa kullan, yoksa güvenli fallback)
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ===== MoodTracker2 ile AYNI yardımcılar =====
double _w(double v) { try { return v.w; } catch (_) { return v; } }
double _h(double v) { try { return v.h; } catch (_) { return v; } }
double _sp(double v){ try { return v.sp; } catch (_) { return v; } }
double _r(double v) { try { return v.r; } catch (_) { return v; } }

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  // Başlık / Alt başlık
  static const double kTitleH = 39;
  static const double kTitleTopGap = 16;
  static const double kSubH = 18;
  static const double kSubTopGap = 1;

  // Etiket
  static const double kEmojiLabelH = 26;

  // Üst meta bar
  static const double kMetaTop = 16;
  static const double kMetaHeight = 33.33;

  // ====== Tarih & Saat ======
  late DateTime _now;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
    ));

    _now = DateTime.now();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      if (now.minute != _now.minute) setState(() => _now = now);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final p in [...moodAssetSmall.values, ...moodAssetLarge.values]) {
        precacheImage(AssetImage(p), context);
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _dateLabelTR(DateTime now) {
    const aylar = [
      "Ocak","Şubat","Mart","Nisan","Mayıs","Haziran",
      "Temmuz","Ağustos","Eylül","Ekim","Kasım","Aralık"
    ];
    final bugun = DateTime.now();
    final isToday = now.year == bugun.year && now.month == bugun.month && now.day == bugun.day;
    final gun = now.day;
    final ayAd = aylar[now.month - 1];
    return isToday ? "Bugün, $gun $ayAd" : "$gun $ayAd";
  }

  String _timeLabel(DateTime now) {
    String two(int n) => n < 10 ? "0$n" : "$n";
    return "${two(now.hour)}:${two(now.minute)}";
  }

  TextStyle _dateStyle(BuildContext context) {
    try { return AppTextStyles.of(context).body2Bold.copyWith(color: Colors.white); }
    catch (_) { return TextStyle(fontSize: _sp(14), fontWeight: FontWeight.w700, color: Colors.white); }
  }
  TextStyle _timeStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(color: Colors.white); }
    catch (_) { return TextStyle(fontSize: _sp(16), fontWeight: FontWeight.w700, color: Colors.white); }
  }

  // Seçili duygu
  String _selectedMood = 'cokmutlu';
  static const List<String> kMoodOrder = [
    'cokuzgun', 'uzgun', 'orta', 'mutlu', 'cokmutlu'
  ];
  int _prevMoodIndex = 4;

  // Bottom nav
  int _index = 1;
  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];

  // Assets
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

  // Responsive yardımcılar
  double _screenW(BuildContext c) => MediaQuery.of(c).size.width;
  double _scale(BuildContext c) => (_screenW(c) / 390.0).clamp(0.9, 1.2);
  double _fs(BuildContext c, double base) => base * _scale(c);
  double _capTS(BuildContext c, [double max = 1.2]) =>
      math.min(MediaQuery.textScaleFactorOf(c), max);

  @override
  Widget build(BuildContext context) {
    final now = _now;
    final screenW = MediaQuery.of(context).size.width;

    // Alt panel boyutları
    final bottomBoxW = screenW * 0.90;
    final targetGaugeH = bottomBoxW * 0.52;

    // ⬇ Track ile birebir görünsün diye selector yüksekliği SABİT 40.h
    final double selectorH = _h(40);

    // Button yüksekliği (scale + clamp olabilir)
    const double _buttonBase = 56.0;
    final double buttonH   = (_buttonBase * _scale(context)).clamp(48.0, 72.0);

    // Boşluklar
    const double gap1Base = 12.0;
    const double gap2Base = 10.0;

    final double extraSelectorTop = 30;
    final double extraButtonTop   = 8;

    final double bottomBoxH = targetGaugeH
        + gap1Base + extraSelectorTop
        + selectorH
        + gap2Base + extraButtonTop
        + buttonH;

    // Emoji boyutu
    final double emojiW = (screenW * 0.55).clamp(150.0, 240.0);
    final double emojiH = (emojiW * 0.78).clamp(130.0, 200.0);

    return SafeArea(child:  Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Container(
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
              final double titleTop = _h(kMetaTop) + _h(kMetaHeight) + kTitleTopGap;
              final double titleW = screenW * 0.9;
              final double subW = screenW * 0.9;

              // Emoji pozisyonu
              final double emojiTop = titleTop + kTitleH + kSubH + 4;
              final double emojiLeft = (screenW - emojiW) / 2;

              // Etiket pozisyonu
              final double labelLift = emojiH * 0.14;
              final double emojiLabelTop = emojiTop + emojiH - labelLift;
              final double emojiLabelW = screenW * 0.8;
              final double emojiLabelLeft = (screenW - emojiLabelW) / 2;

              // Alt panel pozisyonu
              final double bottomBoxTop = emojiLabelTop + kEmojiLabelH + 10;

              // İçerik yüksekliği
              final double contentHeight = bottomBoxTop + bottomBoxH + 20;
              final double minContentHeight = screenH - _h(40) - 60;
              final double finalContentHeight =
                  contentHeight.clamp(minContentHeight, screenH * 1.8);

              return SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: _h(40) + MediaQuery.of(context).padding.bottom,
                ),
                child: SizedBox(
                  height: finalContentHeight,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      // ÜST META BAR
                      Positioned(
                        top: _h(kMetaTop),
                        left: 0,
                        right: 0,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: _w(12)),
                          child: _TopMetaBar(
                            dateText: _dateLabelTR(now),
                            timeText: _timeLabel(now),
                            dateStyle: _dateStyle(context),
                            timeStyle: _timeStyle(context),
                            onClose: () {
                              if (Navigator.canPop(context)) {
                                Navigator.pop(context);
                              }
                            },
                          ),
                        ),
                      ),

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
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontSize: _sp(30),
                                  fontWeight: FontWeight.w700,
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
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontWeight: FontWeight.w700,
                                  fontSize: _sp(14),
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ANA EMOJI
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

                      // DİNAMİK ETİKET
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
                            targetGaugeHeightByWidth: 0.52,
                            fixedSelectorHeight: selectorH,
                            fixedButtonHeight: buttonH,
                            extraSelectorTop: extraSelectorTop,
                            extraButtonTop: extraButtonTop,
                            selectorWidthFrac: 0.85,
                            shiftFrac: 0.0,
                            selectedMood: _selectedMood,
                            fromIndex: _prevMoodIndex,
                            moodAssets: moodAssetSmall,
                            onMoodSelected: (m) => setState(() {
                              _prevMoodIndex = kMoodOrder.indexOf(_selectedMood);
                              _selectedMood = m;
                            }),
                            rightShiftFrac: 0.0,
                            buttonText: moodToSentence[_selectedMood] ?? 'Seçim yapın',
                            onSubmit: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const MoodTracker2() ),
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

class _TopMetaBar extends StatelessWidget {
  const _TopMetaBar({
    required this.dateText,
    required this.timeText,
    required this.onClose,
    required this.dateStyle,
    required this.timeStyle,
  });

  final String dateText;
  final String timeText;
  final VoidCallback onClose;
  final TextStyle dateStyle;
  final TextStyle timeStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(_r(999)),
          onTap: onClose,
          child: SizedBox(
            width: _w(33.33), height: _w(33.33),
            child: Center(
              child: Iconify(MaterialSymbols.arrow_back_rounded, color: Colors.white, size: _r(28)),
            ),
          ),
        ),
        SizedBox(width: _w(12)),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: _w(127)),
                child: Text(dateText, style: dateStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              SizedBox(width: _w(8)),
              SizedBox(
                width: _w(24), height: _w(24),
                child: Center(child: Iconify(Mdi.calendar_outline, color: Colors.white, size: _r(24))),
              ),
            ],
          ),
        ),
        Row(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: _w(44), minHeight: _h(21)),
              child: Text(timeText, style: timeStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            SizedBox(width: _w(8)),
            SizedBox(
              width: _w(24), height: _w(24),
              child: Center(child: Iconify(Mdi.clock_outline, color: Colors.white, size: _r(24)) ),
            ),
          ],
        ),
      ],
    );
  }
}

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
  final String buttonText;
  final VoidCallback onSubmit;

  const MoodPanel({
    super.key,
    required this.selectedMood,
    required this.fromIndex,
    required this.moodAssets,
    required this.shiftFrac,
    required this.onMoodSelected,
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

        // Selector/Button yükseklikleri
        double selectorH = (fixedSelectorHeight ?? _h(40));
        double buttonH   = (fixedButtonHeight   ?? 56.0);
        selectorH = selectorH.clamp(40.0, 64.0);
        buttonH   = buttonH.clamp(48.0, 72.0);

        // Aralıklar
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

            // === TIKLANAMAZ STEPPER: her zaman 1 seçili ===
            SizedBox(
              width: w,
              height: selectorH,
              child: Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: w * selectorWidthFrac,
                  height: selectorH,
                  child: Center(
                    child: ProgressStepper(
                      currentStep: 1,
                      width: w * selectorWidthFrac,
                      height: selectorH,
                      circleSize: _w(36), // ⬅ Track ile birebir
                      activeColor: AppTheme.indigo,
                      inactiveColor: Colors.white,
                      showCheckForPastSteps: true,
                    ),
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
                  child: GradientText(
                    buttonText,
                    // CSS: background: var(--Purple, linear-gradient(0deg, #687FE5 0%, #687FE5 100%));
                    gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Color(0xFF687FE5), Color(0xFF687FE5)],
                    ),
                    // /* body/bold */
                    style: const TextStyle(
                      fontFamily: 'DM Sans',
                      fontSize: 16,
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.w700,
                      height: 1.0, // line-height: normal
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
        final stroke = size.width * 0.18;
        final bottomMargin = size.width * 0.08;
        final emojiSize = size.width * 0.18;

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

          final mood = _MoodPageState.kMoodOrder[i];
          final asset = moodAssets[mood] ?? moodAssets['mutlu']!;
          final bool isSelected = i == selectedIndex;
          final double sizePx = isSelected ? emojiSize * 1.12 : emojiSize;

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

    for (int i = 0; i < segmentColors.length; i++) {
      arcPaint.color = segmentColors[i];
      final start = math.pi + i * step;
      canvas.drawArc(rect, start, step, false, arcPaint);
    }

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

/* ============================================================================
 *  ProgressStepper — TIKLANAMAZ, her zaman 1 seçili
 * ==========================================================================*/
class ProgressStepper extends StatelessWidget {
  const ProgressStepper({
    super.key,
    required this.currentStep, // 1..3
    this.activeColor = const Color(0xFF687FE5),
    this.inactiveColor = Colors.white,
    this.width = 283,
    this.height = 40,
    this.circleSize = 36,
    this.showCheckForPastSteps = true,
  }) : assert(currentStep >= 1 && currentStep <= 3);

  final int currentStep;
  final Color activeColor;
  final Color inactiveColor;
  final double width;
  final double height;
  final double circleSize;
  final bool showCheckForPastSteps;

  TextStyle _num(Color c) =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)
          .copyWith(color: c);

  Widget _line(bool active) => Expanded(
        child: SizedBox(
          height: 2,
          child: DecoratedBox(
            decoration: BoxDecoration(color: active ? activeColor : inactiveColor),
          ),
        ),
      );

  Widget _done() => Container(
        width: circleSize,
        height: circleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: activeColor,
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Center(child: Icon(Icons.check, size: _r(18), color: Colors.white)),
      );

  Widget _current(String text) => Container(
        width: circleSize,
        height: circleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: activeColor,
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Center(child: Text(text, style: _num(Colors.white))),
      );

  Widget _upcoming(String text) => Container(
        width: circleSize,
        height: circleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: activeColor, width: 2),
        ),
        child: Center(child: Text(text, style: _num(activeColor))),
      );

  @override
  Widget build(BuildContext context) {
    final Widget step1 =
        currentStep > 1 && showCheckForPastSteps ? _done() : _current("1");
    final Widget step2 = currentStep > 2 && showCheckForPastSteps
        ? _done()
        : (currentStep == 2 ? _current("2") : _upcoming("2"));
    final Widget step3 =
        currentStep >= 3 ? _current("3") : _upcoming("3");

    final Widget line12 = (currentStep >= 2) ? _line(true) : _line(false);
    final Widget line23 = (currentStep >= 3) ? _line(true) : _line(false);

    return SizedBox(
      width: width,
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          step1,
          const SizedBox(width: 12),
          line12,
          const SizedBox(width: 12),
          step2,
          const SizedBox(width: 12),
          line23,
          const SizedBox(width: 12),
          step3,
        ],
      ),
    );
  }
}

/// Gradient text helper to mimic:
/// background: var(--Purple, linear-gradient(0deg, #687FE5 0%, #687FE5 100%));
/// background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent;
class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.gradient,
    required this.style,
    this.maxLines,
    this.overflow,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final Gradient gradient;
  final TextStyle style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(Offset.zero & bounds.size),
      blendMode: BlendMode.srcIn,
      child: Text(
        text,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
        // Color is ignored by ShaderMask (srcIn),
        // but set to white for better semantics.
        style: style.copyWith(color: Colors.white),
      ),
    );
  }
}

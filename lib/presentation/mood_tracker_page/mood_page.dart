// lib/mood_page.dart
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:colorful_iconify_flutter/icons/twemoji.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});
  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  // Arkaplan
  static const Color kBg = Color(0xFF687FE5);

  // İçerik kaydırma alt padding (nav bar + fab için güvenli alan) - AZALTILDI
  static const double kBodyBottomPadding = 40.0; // 100.0 → 40.0

  // Üst Frame
  static const double kOuterWidth = 372;
  static const double kOuterHeight = 64;
  static const double kOuterPadL = 24;
  static const double kOuterPadR = 16;
  static const double kOuterPadT = 12, kOuterPadB = 12;
  static const double kOuterGap = 28;
  static const double kOuterTop = 2;

  // İç öğeler
  static const double kRowH = 24;
  static const double kInnerGap = 6;
  static const double kIcon24 = 24;

  // X düğmesi
  static const double kCloseBox = 33.33;
  static const double kCloseIcon = 20;

  // Tipografi
  static const double kFont14 = 14;
  static const FontWeight kW700 = FontWeight.w700;

  // Başlık / Alt başlık
  static const double kTitleH = 39;
  static const double kTitleTopGap = 6;
  static const double kSubH = 18;
  static const double kSubTopGap = 2;

  // Ana emoji - KÜÇÜLTÜLDÜ
  static const double kEmojiW = 180; // 220 → 180
  static const double kEmojiH = 140; // 168 → 140

  // Etiket
  static const double kEmojiLabelH = 26;
  static const double kEmojiLabelTopGap = 8;

  // Alt panel mesafesi - AZALTILDI
  static const double kBottomBoxGapTop = 8; // 12 → 8

  // Tarih & Saat (UTC+3)
  late String _dateText;
  late String _timeText;
  Timer? _timer;

  // Seçili duygu
  String _selectedMood = 'cokmutlu';
  static const List<String> kMoodOrder = [
    'cokuzgun', 'uzgun', 'normal', 'mutlu', 'cokmutlu'
  ];
  int _prevMoodIndex = 4;

  // 1-2-3 seviye
  int _selectedLevel = 1;

  // Bottom nav (Modum seçili)
  int _index = 1;
  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];

  // Twemoji eşleşmeleri
  final Map<String, String> moodToIcon = const {
    'normal': 'assets/icons/orta.png',
    'cokmutlu': Twemoji.star_struck,
    'cokuzgun': Twemoji.crying_face,
    'mutlu': Twemoji.smiling_face_with_smiling_eyes,
    'uzgun': Twemoji.worried_face,
  };

  // Etiket metinleri
  final Map<String, String> moodTitle = const {
    'cokuzgun': 'ÇOK MUTSUZ',
    'uzgun': 'MUTSUZ',
    'normal': 'NORMAL',
    'mutlu': 'MUTLU',
    'cokmutlu': 'ÇOK MUTLU',
  };

  // Buton metinleri
  final Map<String, String> moodToSentence = const {
    'cokuzgun': 'Çok Mutsuz Hissediyorum',
    'uzgun': 'Mutsuz Hissediyorum',
    'normal': 'Normal Hissediyorum',
    'mutlu': 'Mutlu Hissediyorum',
    'cokmutlu': 'Çok Mutlu Hissediyorum',
  };

  @override
  void initState() {
    super.initState();
    _tickNowTR();
    _scheduleMinuteAligned();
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

    // Alt panel boyutları - OPTİMİZE EDİLDİ
    final bottomBoxW = screenW * 0.90; // 0.92 → 0.90
    final targetGaugeH = bottomBoxW * 0.45; // 0.52 → 0.45 (daha kompakt)
    const selectorH = 50.0; // 52.0 → 50.0
    const gap1 = 12.0; // 14.0 → 12.0
    const gap2 = 10.0; // 12.0 → 10.0
    const buttonH = 56.0; // 60.0 → 56.0
    final bottomBoxH = targetGaugeH + gap1 + selectorH + gap2 + buttonH;

    return SafeArea(child:  Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [AppTheme.indigo, Color(0xFF91A2EA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent.withOpacity(0),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double screenW = constraints.maxWidth;
              final double screenH = constraints.maxHeight;

              // Üst yerleşimler
              final double titleTop = kOuterTop + kOuterHeight + kTitleTopGap;
              final double titleW = screenW * 0.9;
              final double subW = screenW * 0.9;

              // Emoji pozisyonu - YUKARIYA ÇEKILDI
              final double emojiTop = titleTop + kTitleH + kSubH + 4; // 8 → 4
              final double emojiLeft = (screenW - kEmojiW) / 2;

              final double emojiLabelTop = emojiTop + kEmojiH + kEmojiLabelTopGap;
              final double emojiLabelW = screenW * 0.8;
              final double emojiLabelLeft = (screenW - emojiLabelW) / 2;

              // Alt panel pozisyonu - DAHA FAZLA YUKARI ÇEKILDI
              final double bottomBoxTop = emojiLabelTop + kEmojiLabelH - 2; // +kBottomBoxGapTop → -2 (6 pixel yukarı!)

              // Toplam content yüksekliği - AZALTILDI
              final double contentHeight = bottomBoxTop + bottomBoxH + 20; // 24 → 20

              // Minimum yükseklik kontrol - EKLENDI
              final double minContentHeight = screenH - kBodyBottomPadding - 60;
              final double finalContentHeight = math.max(contentHeight, minContentHeight);

              return SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: kBodyBottomPadding + MediaQuery.of(context).padding.bottom,
                ),
                child: SizedBox(
                  height: finalContentHeight,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      // ÜST FRAME
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: kOuterTop),
                          child: Container(
                            width: kOuterWidth,
                            height: kOuterHeight,
                            padding: const EdgeInsets.fromLTRB(
                              kOuterPadL, kOuterPadT, kOuterPadR, kOuterPadB,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: kCloseBox,
                                  height: kCloseBox,
                                  child: Material(
                                    color: Colors.white,
                                    shape: const CircleBorder(),
                                    child: InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: () {
                                        if (Navigator.canPop(context)) {
                                          Navigator.pop(context);
                                        }
                                      },
                                      child: const Center(
                                        child: Icon(Icons.close,
                                            size: kCloseIcon, color: kBg),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: kOuterGap),
                                SizedBox(
                                  height: kRowH,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _dateText,
                                        style: const TextStyle(
                                          fontFamily: 'DM Sans',
                                          fontSize: kFont14,
                                          fontWeight: kW700,
                                          color: Colors.white,
                                          height: 1.0,
                                        ),
                                      ),
                                      const SizedBox(width: kInnerGap),
                                      const Icon(Icons.calendar_today_outlined,
                                          size: kIcon24, color: Colors.white),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: kOuterGap),
                                SizedBox(
                                  height: kRowH,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _timeText,
                                        style: const TextStyle(
                                          fontFamily: 'DM Sans',
                                          fontSize: kFont14,
                                          fontWeight: kW700,
                                          color: Colors.white,
                                          height: 1.0,
                                        ),
                                      ),
                                      const SizedBox(width: kInnerGap),
                                      const Icon(Icons.access_time,
                                          size: kIcon24, color: Colors.white),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
                          child: const Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Günlük Duygu Takibi',
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontSize: 30,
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
                          child: const Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Bugün nasıl hissediyorsun?',
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontWeight: kW700,
                                  fontSize: 14,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ANA EMOJI - BOYUT KÜÇÜLTÜLDÜ
                      Positioned(
                        top: emojiTop,
                        left: emojiLeft,
                        child: SizedBox(
                          width: kEmojiW,
                          height: kEmojiH,
                          child: Center(
                            child: Iconify(
                              moodToIcon[_selectedMood] ??
                                  Twemoji.smiling_face_with_smiling_eyes,
                              size: 110, // 132 → 110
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
                                style: const TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18, // 20 → 18 (küçültüldü)
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // ALT PANEL - OPTİMİZE EDİLDİ
                      Positioned(
                        top: bottomBoxTop,
                        left: (screenW - bottomBoxW) / 2,
                        child: SizedBox(
                          width: bottomBoxW,
                          height: bottomBoxH,
                          child: MoodPanel(
                            targetGaugeHeightByWidth: 0.45, // 0.52 → 0.45
                            fixedSelectorHeight: selectorH,
                            fixedButtonHeight: buttonH,
                            extraSelectorTop: 4, // 6 → 4
                            extraButtonTop: 6, // 8 → 6
                            selectorWidthFrac: 0.85, // 0.88 → 0.85

                            shiftFrac: 0.0,
                            selectedMood: _selectedMood,
                            fromIndex: _prevMoodIndex,
                            moodToIcon: moodToIcon,
                            onMoodSelected: (m) => setState(() {
                              _prevMoodIndex = kMoodOrder.indexOf(_selectedMood);
                              _selectedMood = m;
                            }),
                            level: _selectedLevel,
                            onLevelChange: (lvl) => setState(() {
                              _selectedLevel = lvl;
                            }),
                            rightShiftFrac: 0.0,
                            buttonText: moodToSentence[_selectedMood] ?? 'Seçim yapın',
                            onSubmit: () {
                              setState(() => _selectedLevel = 2);
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const NextPage()),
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

        // --- FAB + Bottom Nav ---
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
      ),
    ),
    );

  }
}

/// Alt panel: gauge + 1–2–3 + buton - OPTİMİZE EDİLDİ
class MoodPanel extends StatelessWidget {
  final String selectedMood;
  final int fromIndex;
  final Map<String, String> moodToIcon;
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
    required this.moodToIcon,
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

        // Boyut hesaplamaları - OPTİMİZE EDİLDİ
        double gaugeH = w * targetGaugeHeightByWidth;
        double selectorH = fixedSelectorHeight ?? 50.0;
        double buttonH = fixedButtonHeight ?? 56.0;
        double gap1 = 12.0 + extraSelectorTop;
        double gap2 = 10.0 + extraButtonTop;

        // Toplam hedef
        double total = gaugeH + gap1 + selectorH + gap2 + buttonH;

        // Yükseklik uyarlaması - İYİLEŞTİRİLDİ
        if (total > h) {
          double overflow = total - h;
          
          // Önce boşlukları azalt
          if (overflow > 0 && gap1 > 8.0) {
            double cutGap1 = math.min(overflow, gap1 - 8.0);
            gap1 -= cutGap1;
            overflow -= cutGap1;
          }
          
          if (overflow > 0 && gap2 > 6.0) {
            double cutGap2 = math.min(overflow, gap2 - 6.0);
            gap2 -= cutGap2;
            overflow -= cutGap2;
          }
          
          // Sonra gauge'ı küçült
          if (overflow > 0) {
            double cutGauge = math.min(overflow, gaugeH * 0.2);
            gaugeH -= cutGauge;
            overflow -= cutGauge;
          }
          
          // En son buton yüksekliğini azalt
          if (overflow > 0 && buttonH > 48.0) {
            double cutButton = math.min(overflow, buttonH - 48.0);
            buttonH -= cutButton;
          }
        }

        return Column(
          children: [
            // Gauge - KÜÇÜLTÜLDÜ
            SizedBox(
              width: w,
              height: gaugeH,
              child: MoodGauge(
                selectedMood: selectedMood,
                fromIndex: fromIndex,
                moodToIcon: moodToIcon,
                shiftFrac: shiftFrac,
                onMoodSelected: onMoodSelected,
              ),
            ),

            SizedBox(height: gap1),

            // 1-2-3 bar - GÖRÜNÜRLÜKTEKİ SORUNLAR DÜZELTİLDİ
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

            // BUTON - GÖRÜNÜRLÜKTEKİ SORUNLAR DÜZELTİLDİ
            SizedBox(
              width: w,
              height: buttonH,
              child: ElevatedButton(
                onPressed: onSubmit,
                style: ElevatedButton.styleFrom(
                  elevation: 3, // 2 → 3 (daha belirgin)
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF2E3A8C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28), // StadiumBorder yerine
                  ),
                  minimumSize: Size.fromHeight(buttonH),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20, // 26 → 20
                    vertical: 12, // 14 → 12
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    buttonText,
                    style: TextStyle(
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w700,
                      fontSize: 16, // 17 → 16 (küçültüldü ama hala okunabilir)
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

/// Gauge (yarım daire + emojiler + ibre) - KÜÇÜLTÜLDÜ VE OPTİMİZE EDİLDİ
class MoodGauge extends StatelessWidget {
  final String selectedMood;
  final int fromIndex;
  final Map<String, String> moodToIcon;
  final double shiftFrac;
  final ValueChanged<String>? onMoodSelected;

  const MoodGauge({
    super.key,
    required this.selectedMood,
    required this.fromIndex,
    required this.moodToIcon,
    this.shiftFrac = 0.0,
    this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    const order = _MoodPageState.kMoodOrder;

    return LayoutBuilder(
      builder: (context, c) {
        final size = Size(c.maxWidth, c.maxHeight);

        // Daha kompakt boyutlar
        final stroke       = size.width * 0.20; // 0.16 → 0.14
        final bottomMargin = size.width * 0.04; // 0.10 → 0.08
        final emojiSize    = size.width * 0.15; // 0.165 → 0.15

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
          duration: const Duration(milliseconds: 300), // 350 → 300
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
          final iconName = moodToIcon[mood] ?? moodToIcon['mutlu']!;

          final bool isSelected = i == selectedIndex;
          final double sizePx = isSelected ? emojiSize * 1.1 : emojiSize; // 1.08 → 1.1

          emojis.add(Positioned(
            left: ex - sizePx / 2,
            top: ey - sizePx / 2,
            child: GestureDetector(
              onTap: () => onMoodSelected?.call(mood),
              child: Container(
                width: sizePx,
                height: sizePx,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
                    width: isSelected ? 3 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isSelected ? 0.2 : 0.12),
                      blurRadius: isSelected ? 8 : 4,
                      offset: Offset(0, isSelected ? 3 : 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Iconify(iconName, size: sizePx * 0.6), // 0.62 → 0.6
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

/// 1-2-3 Level Selector - GÖRÜNÜRLÜKTEKİ SORUNLAR DÜZELTİLDİ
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
      final w = c.maxWidth;
      final h = c.maxHeight;

      final trackW = w;
      final dotSize = math.min(38.0, h * 0.85); // 40.0 → 38.0
      final trackTop = h / 2;

      return Center(
        child: SizedBox(
          width: trackW,
          height: h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: trackTop - 1.5, // -1 → -1.5 (biraz daha kalın)
                left: 0,
                right: 0,
                child: Container(
                  height: 3, // 2 → 3
                  color: Colors.white.withOpacity(0.7), // 0.6 → 0.7
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(3, (i) {
                  final n = i + 1;
                  final selected = n == level;
                  return _NumberDot(
                    number: n,
                    size: dotSize,
                    selected: selected,
                    onTap: () => onLevelChange(n),
                  );
                }),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _NumberDot extends StatelessWidget {
  final int number;
  final double size;
  final bool selected;
  final VoidCallback onTap;
  const _NumberDot({
    required this.number,
    required this.size,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? Colors.white : Colors.transparent;
    final txt = selected ? const Color(0xFF2E3A8C) : Colors.white;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white, 
              width: selected ? 3 : 2, // Seçili olanın border'ı daha kalın
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ]
                : null,
          ),
          child: Text(
            '$number',
            style: TextStyle(
              fontFamily: 'DM Sans',
              fontSize: size * 0.4, // 0.42 → 0.4
              fontWeight: FontWeight.w700,
              color: txt,
              height: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

/// Painter — yarım daire + ibre - OPTİMİZE EDİLDİ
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

    // Gauge segmentlerini çiz
    for (int i = 0; i < segmentColors.length; i++) {
      arcPaint.color = segmentColors[i];
      final start = math.pi + i * step;
      canvas.drawArc(rect, start, step, false, arcPaint);
    }

    // İbre çiz
    final theta = math.pi + (selectedIndexT + 0.5) * step;
    final tipR = r - stroke * 0.1; // 0.12 → 0.1
    final baseR = stroke * 0.45; // 0.48 → 0.45
    const spread = 0.22; // 0.24 → 0.22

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

    final pointerPaint = Paint()..color = AppTheme.newBlack; // 0.6 → 0.7
    canvas.drawPath(pointerPath, pointerPaint);

    // Merkez düğme
    final knobOuter = Paint()..color = Colors.white;
    final knobInner = Paint()..color = const Color(0xFFFFD85F);
    canvas.drawCircle(center, stroke * 0.30, knobOuter); // 0.40 → 0.35
    canvas.drawCircle(center, stroke * 0.25, knobInner); // 0.30 → 0.25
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
class CenterDiamondButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  const CenterDiamondButton({
    super.key,
    this.color = const Color(0xFF4E67E9),
    this.icon = Icons.close,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const size = 56.0;
    return SizedBox(
      height: size,
      width: size,
      child: Transform.rotate(
        angle: math.pi / 4,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Transform.rotate(
                angle: -math.pi / 4,
                child: const Icon(Icons.close, color: Colors.white, size: 28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Basit sonraki sayfa (örnek)
class NextPage extends StatelessWidget {
  const NextPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İkinci Adım')),
      body: const Center(child: Text('Burada ikinci sayfa içeriği gelecek.')),
    );
  }
}
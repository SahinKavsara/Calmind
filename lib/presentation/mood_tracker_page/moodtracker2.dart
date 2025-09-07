import 'dart:async';
import 'dart:math' as math;
import 'package:calmind/presentation/mood_tracker_page/moodtracker3.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';

double _w(double v) { try { return v.w; } catch (_) { return v; } }
double _h(double v) { try { return v.h; } catch (_) { return v; } }
double _sp(double v){ try { return v.sp; } catch (_) { return v; } }
double _r(double v) { try { return v.r; } catch (_) { return v; } }

class MoodTracker2 extends StatefulWidget {
  const MoodTracker2({super.key});
  @override
  State<MoodTracker2> createState() => _MoodTracker2State();
}

class _MoodTracker2State extends State<MoodTracker2> {
  late DateTime _now;
  Timer? _ticker;
  int _index = 1;
  final _items = const [
    BottomNavItem(icon: Icons.home_rounded, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions_rounded, label: "Modum"),
    BottomNavItem(icon: Icons.groups_rounded, label: "Topluluk"),
    BottomNavItem(icon: Icons.person_rounded, label: "Profil"),
  ];

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      if (now.minute != _now.minute) setState(() => _now = now);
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

  @override
  Widget build(BuildContext context) {
    final now = _now;
    return
      SafeArea(child:  Scaffold(
        extendBody: true,
        backgroundColor: Colors.indigo,
        body: Stack(
          children: [
            // arka plan
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppTheme.indigo, Color.alphaBlend(Colors.white.withOpacity(0.28), AppTheme.indigo)],
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.95, 0.95), radius: 1.1,
                      colors: [Colors.white.withOpacity(0.15), Colors.transparent],
                      stops: const [0.0, 1.0],
                    ),
                  ),
                ),
              ),
            ),
            // içerik
            Positioned(
              top: _h(16),
              left: 0,
              right: 0,
              bottom: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: _w(12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _TopMetaBar(
                      dateText: _dateLabelTR(now),
                      timeText: _timeLabel(now),
                      dateStyle: _dateStyle(context),
                      timeStyle: _timeStyle(context),
                      onClose: () => Navigator.of(context).pop(), // ⬅️ Geri tuşu (tasarım aynı)
                    ),
                    SizedBox(height: _h(16)),
                    Text(
                      "Günlük Duygu Takibi",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.of(context).heading4Bold.copyWith(
                        fontSize: _sp(30),
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: _h(1)),
                    Text(
                      "Bugün sana neler düşündürdü?",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.of(context).body2Bold.copyWith(
                        fontSize: _sp(14),
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: _h(6)),
                    // kaydırılabilir alan
                    Expanded(
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(bottom: _h(24)),
                        children: [
                          const _HealthCard(),
                          SizedBox(height: _h(16)),
                          const _SocialCard(),
                          SizedBox(height: _h(16)),
                          const _WorkCard(),
                          SizedBox(height: _h(16)),
                          const _EducationCard(),
                          SizedBox(height: _h(16)),
                          const _PersonalGrowthCard(),
                          SizedBox(height: _h(16)),
                          const _MoreCard(), // “Daha fazlası..”
                          const SizedBox(height: 20), // kartın ALTINDA 20px boşluk

                          // Stepper (283x40) – ortalanmış
                          Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: _w(320)),
                              child: const _ProgressStepper(currentStep: 2),
                            ),
                          ),

                          // Stepper'ın 18px altına "Devam Et" (283x48)
                          SizedBox(height: _h(18)),
                          Center(
                            child: SizedBox(
                              width: _w(283),
                              height: _h(48),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(_r(20)),
                                    side: BorderSide(color: AppTheme.indigo, width: 1),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const MoodTracker3()),
                                  );
                                },
                                child: Builder(
                                  builder: (ctx) {
                                    try {
                                      return Text(
                                        "Devam Et",
                                        style: AppTextStyles.of(ctx).bodyBold.copyWith(
                                          fontSize: _sp(16),
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.indigo,
                                        ),
                                      );
                                    } catch (_) {
                                      return Text(
                                        "Devam Et",
                                        style: TextStyle(
                                          fontSize: _sp(16),
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.indigo,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),

                          // ✅ Buton ile navbar arasında boşluk
                          SizedBox(height: _h(100)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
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
      ));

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
              child: Center(child: Iconify(Mdi.clock_outline, color: Colors.white, size: _r(24))),
            ),
          ],
        ),
      ],
    );
  }
}

/* ======= Aşağıdaki kartlar değişmedi ======= */
class _HealthCard extends StatefulWidget {
  const _HealthCard();
  @override
  State<_HealthCard> createState() => _HealthCardState();
}
class _HealthCardState extends State<_HealthCard> {
  bool _expanded = true;
  final Set<int> _selected = <int>{};

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _captionStyle(BuildContext context) {
    try { return AppTextStyles.of(context).captionMedium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
  }
  Color get _peach { try { return AppTheme.peach; } catch (_) { return const Color(0xFFFFD1B3); } }

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(Mdi.pill, "İlaç Kullanımı"),
      _Item(MaterialSymbols.psychology_alt_rounded, "Terapi"),
      _Item(MaterialSymbols.local_hospital_rounded, "Hastalık"),
      _Item(MaterialSymbols.sports_handball_rounded,"Egzersiz"),
      _Item(MaterialSymbols.spa, "Menstrüasyon"),
      _Item(MaterialSymbols.bedtime_off_rounded, "Uykusuzluk"),
      _Item(Mdi.smoking, "Sigara"),
      _Item(Mdi.alcohol, "Alkol"),
    ];

    final double cardW = _w(350);
    final double cardH = _h(230);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Sağlık", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(MaterialSymbols.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(height: 1, thickness: 1, color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: _w(6),
                  mainAxisSpacing: _h(6),
                  mainAxisExtent: _h(80),
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = _selected.contains(i);
                  return _ChipItem(
                    iconData: it.iconData,
                    label: it.label,
                    selected: selected,
                    peach: _peach,
                    captionStyle: _captionStyle(context),
                    onTap: () => setState(() { if (selected) _selected.remove(i); else _selected.add(i); }),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _SocialCard extends StatefulWidget {
  const _SocialCard();
  @override
  State<_SocialCard> createState() => _SocialCardState();
}
class _SocialCardState extends State<_SocialCard> {
  bool _expanded = true;
  final Set<int> _selected = <int>{};

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _captionStyle(BuildContext context) {
    try { return AppTextStyles.of(context).captionMedium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
  }
  Color get _peach { try { return AppTheme.peach; } catch (_) { return const Color(0xFFFFD1B3); } }

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(MaterialSymbols.family_restroom_rounded, "Aile"),
      _Item(MaterialSymbols.emoji_people_rounded, "Arkadaşlar"),
      _Item(MaterialSymbols.work_history, "İş Arkadaşları"),
      _Item(MaterialSymbols.favorite_rounded, "Partner"),
      _Item(MaterialSymbols.phone_android_rounded, "Sosyal Medya"),
    ];

    final double cardW = _w(350);
    final double cardH = _h(230);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Sosyal", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(MaterialSymbols.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(height: 1, thickness: 1, color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: _w(6),
                  mainAxisSpacing: _h(6),
                  mainAxisExtent: _h(80),
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = _selected.contains(i);
                  return _ChipItem(
                    iconData: it.iconData,
                    label: it.label,
                    selected: selected,
                    peach: _peach,
                    captionStyle: _captionStyle(context),
                    onTap: () => setState(() { if (selected) _selected.remove(i); else _selected.add(i); }),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _WorkCard extends StatefulWidget {
  const _WorkCard();
  @override
  State<_WorkCard> createState() => _WorkCardState();
}
class _WorkCardState extends State<_WorkCard> {
  bool _expanded = true;
  final Set<int> _selected = <int>{};

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _captionStyle(BuildContext context) {
    try { return AppTextStyles.of(context).captionMedium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
  }
  Color get _peach { try { return AppTheme.peach; } catch (_) { return const Color(0xFFFFD1B3); } }

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(MaterialSymbols.nest_clock_farsight_analog_rounded, "Ek Mesai"),
      _Item(MaterialSymbols.workspace_premium_rounded, "Terfi"),
      _Item(MaterialSymbols.monetization_on, "Zam"),
      _Item(MaterialSymbols.co_present, "Sunum"),
      _Item(Mdi.briefcase_off, "İşsizlik"),
      _Item(MaterialSymbols.tsunami_rounded, "İzin Günü"),
    ];

    final double cardW = _w(350);
    final double cardH = _h(230);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Çalışma Hayatı", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(MaterialSymbols.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(height: 1, thickness: 1, color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: _w(6),
                  mainAxisSpacing: _h(6),
                  mainAxisExtent: _h(80),
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = _selected.contains(i);
                  return _ChipItem(
                    iconData: it.iconData,
                    label: it.label,
                    selected: selected,
                    peach: _peach,
                    captionStyle: _captionStyle(context),
                    onTap: () => setState(() { if (selected) _selected.remove(i); else _selected.add(i); }),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatefulWidget {
  const _EducationCard();
  @override
  State<_EducationCard> createState() => _EducationCardState();
}
class _EducationCardState extends State<_EducationCard> {
  bool _expanded = true;
  final Set<int> _selected = <int>{};

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _captionStyle(BuildContext context) {
    try { return AppTextStyles.of(context).captionMedium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
  }
  Color get _peach { try { return AppTheme.peach; } catch (_) { return const Color(0xFFFFD1B3); } }

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(MaterialSymbols.menu_book_rounded, "Ders"),
      _Item(MaterialSymbols.quiz_rounded, "Quiz"),
      _Item(MaterialSymbols.edit_note_rounded, "Sınav"),
      _Item(MaterialSymbols.note_add_rounded, "Ödev"),
      _Item(MaterialSymbols.note_alt_rounded, "Proje"),
      _Item(MaterialSymbols.grade_rounded, "Mezuniyet"),
    ];

    final double cardW = _w(350);
    final double cardH = _h(230);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Eğitim", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(MaterialSymbols.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(height: 1, thickness: 1, color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 6 item -> 3+3
                  crossAxisSpacing: _w(6),
                  mainAxisSpacing: _h(6),
                  mainAxisExtent: _h(80),
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = _selected.contains(i);
                  return _ChipItem(
                    iconData: it.iconData,
                    label: it.label,
                    selected: selected,
                    peach: _peach,
                    captionStyle: _captionStyle(context),
                    onTap: () => setState(() { if (selected) _selected.remove(i); else _selected.add(i); }),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _PersonalGrowthCard extends StatefulWidget {
  const _PersonalGrowthCard();
  @override
  State<_PersonalGrowthCard> createState() => _PersonalGrowthCardState();
}
class _PersonalGrowthCardState extends State<_PersonalGrowthCard> {
  bool _expanded = true;
  final Set<int> _selected = <int>{};

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _captionStyle(BuildContext context) {
    try { return AppTextStyles.of(context).captionMedium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(12), color: Colors.black87); }
  }
  Color get _peach { try { return AppTheme.peach; } catch (_) { return const Color(0xFFFFD1B3); } }

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(MaterialSymbols.music_note, "Enstrüman"),
      _Item(MaterialSymbols.self_improvement_rounded, "Meditasyon"),
      _Item(MaterialSymbols.palette, "Resim"),
      _Item(Mdi.gamepad_square, "Hobiler"),
      _Item(MaterialSymbols.self_care, "Kişisel Bakım"),
      _Item(MaterialSymbols.article, "Okuma"),
    ];

    final double cardW = _w(350);
    final double cardH = _h(230);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Kişisel Gelişim", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(MaterialSymbols.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(height: 1, thickness: 1, color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 6 item -> 3+3
                  crossAxisSpacing: _w(6),
                  mainAxisSpacing: _h(6),
                  mainAxisExtent: _h(80),
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = _selected.contains(i);
                  return _ChipItem(
                    iconData: it.iconData,
                    label: it.label,
                    selected: selected,
                    peach: _peach,
                    captionStyle: _captionStyle(context),
                    onTap: () => setState(() { if (selected) _selected.remove(i); else _selected.add(i); }),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

/* ==================== DAHA FAZLASI ==================== */
class _MoreCard extends StatefulWidget {
  const _MoreCard();
  @override
  State<_MoreCard> createState() => _MoreCardState();
}

class _MoreCardState extends State<_MoreCard> {
  bool _expanded = true;
  final TextEditingController _controller = TextEditingController();

  TextStyle _titleStyle(BuildContext context) {
    try { return AppTextStyles.of(context).bodyBold.copyWith(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w700, fontSize: _sp(16), color: Colors.black87); }
  }
  TextStyle _hintStyle(BuildContext context) {
    try { return AppTextStyles.of(context).body2Medium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(14), color: const Color(0xFFA9A9A9)); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(14), color: const Color(0xFFA9A9A9)); }
  }
  TextStyle _inputStyle(BuildContext context) {
    try { return AppTextStyles.of(context).body2Medium.copyWith(fontWeight: FontWeight.w500, fontSize: _sp(14), color: Colors.black); }
    catch (_) { return TextStyle(fontWeight: FontWeight.w500, fontSize: _sp(14), color: Colors.black); }
  }

  @override
  Widget build(BuildContext context) {
    final double cardW = _w(350);
    final double cardH = _h(150);
    final double collapsedH = _h(59);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: cardW,
      height: _expanded ? cardH : collapsedH,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_r(12)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Daha fazlası...", style: _titleStyle(context)),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(_r(999)),
                onTap: () => setState(() => _expanded = !_expanded),
                child: Transform.rotate(
                  angle: -math.pi / 2 * (_expanded ? 1 : -1),
                  child: const Iconify(
                    MaterialSymbols.arrow_back_ios_new_rounded,
                    color: Colors.black87,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: _h(5)),
          Divider(
              height: 1,
              thickness: 1,
              color: const Color(0xFF000000).withOpacity(0.16)),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: TextField(
                controller: _controller,
                style: _inputStyle(context),
                decoration: InputDecoration(
                  hintText: "Buraya yukarıda seçtiklerin haricinde yaptıklarını yazabilirsin...",
                  hintStyle: _hintStyle(context),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                maxLines: null,
                expands: true,
              ),
            ),
        ],
      ),
    );
  }
}

/* ==================== ORTAK ==================== */
class _Item {
  final String iconData;
  final String label;
  _Item(this.iconData, this.label);
}

class _ChipItem extends StatelessWidget {
  const _ChipItem({
    required this.iconData,
    required this.label,
    required this.selected,
    required this.peach,
    required this.captionStyle,
    required this.onTap,
  });

  final String iconData;
  final String label;
  final bool selected;
  final Color peach;
  final TextStyle captionStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? peach.withOpacity(0.45) : const Color(0xFFF2F2F7);

    return InkWell(
      borderRadius: BorderRadius.circular(_r(10)),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: _w(40),
            height: _w(39),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(_r(10)),
            ),
            alignment: Alignment.center,
            child: Iconify(iconData, size: _r(24), color: Colors.black87),
          ),
          SizedBox(height: _h(6)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: _w(2)),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              style: captionStyle,
            ),
          ),
        ],
      ),
    );
  }
}

/* ==================== STEPPER WIDGET ==================== */
class _ProgressStepper extends StatelessWidget {
  const _ProgressStepper({required this.currentStep});
  final int currentStep; // 1..3

  TextStyle _numStyle(BuildContext ctx, Color c) {
    try {
      return AppTextStyles.of(ctx).bodyBold.copyWith(
        fontSize: _sp(16),
        fontWeight: FontWeight.w700,
        color: c,
      );
    } catch (_) {
      return TextStyle(fontSize: _sp(16), fontWeight: FontWeight.w700, color: c);
    }
  }

  @override
  Widget build(BuildContext context) {
    final indigo = AppTheme.indigo;

    // Çizgiler
    Widget indigoLine() => Expanded(
      child: SizedBox(
        height: _h(2),
        child: DecoratedBox(decoration: BoxDecoration(color: indigo)),
      ),
    );
    Widget whiteLine()  => Expanded(
      child: SizedBox(
        height: _h(2),
        child: const DecoratedBox(decoration: BoxDecoration(color: Colors.white)),
      ),
    );

    // Daireler
    Widget circleDone() => Container(
      width: _w(36), height: _w(36),
      decoration: BoxDecoration(shape: BoxShape.circle, color: indigo, border: Border.all(color: Colors.white, width: 2)),
      child: Center(child: Iconify(MaterialSymbols.check, color: Colors.white, size: _r(18))),
    );

    Widget circleCurrent(String text) => Container(
      width: _w(36), height: _w(36),
      decoration: BoxDecoration(shape: BoxShape.circle, color: indigo, border: Border.all(color: Colors.white, width: 2)),
      child: Center(child: Text(text, style: _numStyle(context, Colors.white))),
    );

    // Geçilecek sayfa: içi beyaz, numara indigo, stroke indigo
    Widget circleUpcoming(String text) => Container(
      width: _w(36), height: _w(36),
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: indigo, width: 2)),
      child: Center(child: Text(text, style: _numStyle(context, indigo))),
    );

    // Adımlar
    final step1 = currentStep > 1 ? circleDone() : circleCurrent("1");
    final step2 = currentStep > 2 ? circleDone() : (currentStep == 2 ? circleCurrent("2") : circleUpcoming("2"));
    final step3 = currentStep >= 3 ? circleCurrent("3") : circleUpcoming("3");

    // Çizgiler
    Widget line12 = (currentStep >= 2) ? indigoLine() : whiteLine();
    Widget line23 = (currentStep >= 3) ? indigoLine() : whiteLine();

    return SizedBox(
      width: _w(283),
      height: _h(40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          step1,
          SizedBox(width: _w(12)),
          line12,
          SizedBox(width: _w(12)),
          step2,
          SizedBox(width: _w(12)),
          line23,
          SizedBox(width: _w(12)),
          step3,
        ],
      ),
    );

  }

}

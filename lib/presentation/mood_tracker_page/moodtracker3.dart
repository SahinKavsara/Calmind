import 'dart:async';
import 'dart:math' as math;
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

class MoodTracker3 extends StatefulWidget {
  const MoodTracker3({super.key});
  @override
  State<MoodTracker3> createState() => _MoodTracker3State();
}

class _MoodTracker3State extends State<MoodTracker3> {
  int _index = 1;
  late DateTime _now;
  Timer? _ticker;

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
    return SafeArea(child: Scaffold(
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
                    onBack: () => Navigator.maybePop(context),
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
                    "Bugün neler yaşandı?",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.of(context).body2Bold.copyWith(
                      fontSize: _sp(14),
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: _h(6)),

                  // Kaydırılabilir alan (kartlar hariç)
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: _h(24)),
                      children: [
                        // 25px boşluk ve MoodTracker2'deki “Daha fazlası...” kartının aynısı
                        const SizedBox(height: 25),
                        const _MoreCard(),

                        // Kart ile stepper arasında 75px boşluk
                        const SizedBox(height: 40),

                        // Stepper (283x40) – currentStep: 3
                        Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: _w(320)),
                            child: const _ProgressStepper(currentStep: 3),
                          ),
                        ),

                        // Stepper'ın 18px altına buton (283x48)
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
                              },
                              child: Builder(
                                builder: (ctx) {
                                  try {
                                    return Text(
                                      "Tamamla",
                                      style: AppTextStyles.of(ctx).bodyBold.copyWith(
                                        fontSize: _sp(16),
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.indigo,
                                      ),
                                    );
                                  } catch (_) {
                                    return Text(
                                      "Tamamla",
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
    ) )
     ;
  }
}

/* ==================== TOP META BAR (geri ikonu) ==================== */
class _TopMetaBar extends StatelessWidget {
  const _TopMetaBar({
    required this.dateText,
    required this.timeText,
    required this.onBack,
    required this.dateStyle,
    required this.timeStyle,
  });

  final String dateText;
  final String timeText;
  final VoidCallback onBack;
  final TextStyle dateStyle;
  final TextStyle timeStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(_r(999)),
          onTap: onBack,
          child: SizedBox(
            width: _w(33.33), height: _w(33.33),
            child: Center(
              child: Iconify(
                MaterialSymbols.arrow_back_rounded,
                color: Colors.white,
                size: _r(28),
              ),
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
                child: Text(
                  dateText,
                  style: dateStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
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

/* ==================== “DAHA FAZLASI...” KARTI (MoodTracker2 ile aynı) ==================== */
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
    final double cardW = _w(335);
    final double cardH = _h(330);
    final double collapsedH = _h(56);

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
            offset: const Offset(0, 4),
          )
        ],
      ),
      padding: EdgeInsets.fromLTRB(_w(14), _h(10), _w(14), _h(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Bugünün Bana Düşündürdükleri", style: _titleStyle(context)),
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
            color: const Color(0xFF000000).withOpacity(0.16),
          ),
          SizedBox(height: _h(8)),
          if (_expanded)
            Expanded(
              child: TextField(
                controller: _controller,
                style: _inputStyle(context),
                decoration: InputDecoration(
                  hintText: "Buraya duygularının davranışlarının ve yaşadıklarının sana neler düşündürdüğünü  yazabilirsin...",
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

    // Çizgiler (olduğumuz adıma gelen çizgi indigo, sonrakiye giden beyaz)
    Widget indigoLine() => Expanded(
      child: SizedBox(
        height: _h(2),
        child: DecoratedBox(decoration: BoxDecoration(color: indigo)),
      ),
    );
    Widget whiteLine()  => const Expanded(
      child: SizedBox(
        height: 2,
        child: DecoratedBox(decoration: BoxDecoration(color: Colors.white)),
      ),
    );

    // Daireler
    Widget circleDone() => Container(
      width: _w(36), height: _w(36),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: indigo,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Center(
        child: Iconify(MaterialSymbols.check, color: Colors.white, size: _r(18)),
      ),
    );

    Widget circleCurrent(String text) => Container(
      width: _w(36), height: _w(36),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: indigo,
        border: Border.all(color: Colors.white, width: 2),
      ),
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

    // Çizgiler (1-2 ve 2-3 arası)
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

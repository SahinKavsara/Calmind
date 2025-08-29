import 'package:calmind/presentation/sign_in_page/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});
  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> with TickerProviderStateMixin {
  final List<String> _images = [
    'assets/images/20250811_2043_Zarif Meditasyon Sahnesi_remix_01k2d3egj6edd89sc38vjsyenh 1 (1).png',
    'assets/images/thinking_woman 1 (1).png',
    'assets/images/20250811_2157_Meditasyon ve Müzik_remix_01k2d7nsw9fjktv1sktys8rvkw 1.png',
  ];

  final List<String> _titles = [
    "Calmind'a Hoşgeldin!",
    "Duygularını Takip Et!",
    "Egzersizlerle Rahatla!",
  ];

  final List<String> _descs = [
    "Duygusal iyi oluş yolculuğunda\n yanındayız. Küçük adımlarla başla, büyük\nfark yarat.",
    "Günlük ruh hâlini kaydet, tetikleyicileri\nanla. İlerlemeni grafiklerle gör ve kontrolü\neline al.",
    "Nefes, mindfulness ve CBT araçlarıyla\nstresini azalt.\nSakinliği dakikalar içinde hisset.",
  ];

  final int _count = 3;
  int _index = 0;

  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 360),
  );

  final double _swipeThreshold = 32.0;
  double _dragDx = 0.0;

  // GEÇİŞ YÖNÜ: sağa kaydırınca yeni sayfa soldan sağa değil, "sola kayarak" gelsin (begin +X)
  // sola kaydırınca yeni sayfa "sağa kayarak" gelsin (begin -X)
  // _slideDir = +1 -> begin: Offset(+0.15, 0) ; _slideDir = -1 -> begin: Offset(-0.15, 0)
  int _slideDir = -1;

  void _goTo(int target) {
    final t = target.clamp(0, _count - 1);
    if (t == _index) return;
    setState(() => _index = t);
    _anim..reset()..forward();
  }

  void _next() {
    _slideDir = -1; // ileri → sola kayarak gelsin
    if (_index < _count - 1) _goTo(_index + 1);
  }

  void _prev() {
    _slideDir = 1; // geri → sağa kayarak gelsin
    if (_index > 0) _goTo(_index - 1);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double _dotSize = 20.w;
    final double _spacing = 12.w;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomRight,
                  end: Alignment.topLeft,
                  colors: [
                    AppTheme.blushPink.withOpacity(0.6),
                    AppTheme.lavender.withOpacity(0.6),
                    AppTheme.indigo.withOpacity(0.7),
                  ],
                  stops: const [0.30, 0.40, 0.95],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: (393 + 9 + 9).w),
                child: Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onHorizontalDragStart: (_) => _dragDx = 0.0,
                        onHorizontalDragUpdate: (d) => _dragDx += d.delta.dx,
                        onHorizontalDragEnd: (_) {
                          if (_dragDx.abs() >= _swipeThreshold) {
                            if (_dragDx < 0) {
                              // sola kaydırdı → yeni sayfa SAĞA kayarak gelsin (begin -X)
                              _slideDir = -1;
                              _next();
                            } else {
                              // sağa kaydırdı → yeni sayfa SOLA kayarak gelsin (begin +X)
                              _slideDir = 1;
                              _prev();
                            }
                          }
                          _dragDx = 0.0;
                        },
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 395),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, anim) {
                            final beginOffset = Offset(0.15 * _slideDir, 0.0);
                            final slide = Tween<Offset>(begin: beginOffset, end: Offset.zero).animate(anim);
                            return FadeTransition(
                              opacity: anim,
                              child: SlideTransition(position: slide, child: child),
                            );
                          },
                          child: _SliderBlock(
                            key: ValueKey(_index),
                            imagePath: _images[_index],
                            title: _titles[_index],
                            desc: _descs[_index],
                            animation: _anim,
                          ),
                        ),
                      ),
                      SizedBox(height: 25.h),
                      _DotsIndicator(
                        count: _count,
                        index: _index,
                        dotSize: _dotSize,
                        spacing: _spacing,
                      ),
                      SizedBox(height: 47.h),
                      if (_index < _count - 1)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 120.w,
                              height: 50.h,
                              child: ElevatedButton(
                                onPressed: () {
                                  _slideDir = 1; // "Atla" (sona git) mantıken ileri, ama görsel sola kayarak gelsin diye +1/ -1 tercihini sabit tutuyoruz
                                  _goTo(_count - 1);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: AppTheme.indigo,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.r),
                                    side: const BorderSide(color: AppTheme.indigo, width: 1),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  "Atla",
                                  style: context.textStyles.bodyMedium.copyWith(color: AppTheme.indigo),
                                ),
                              ),
                            ),
                            SizedBox(width: 85.w),
                            SizedBox(
                              width: 120.w,
                              height: 50.h,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Container(color: AppTheme.indigo),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Container(
                                        width: 120.w,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.centerRight,
                                            end: Alignment.centerLeft,
                                            colors: [
                                              Colors.white.withOpacity(0.20),
                                              Colors.white.withOpacity(0.0),
                                            ],
                                            stops: const [0.0, 1.0],
                                          ),
                                        ),
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        _slideDir = -1; // ileri
                                        _next();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        padding: EdgeInsets.zero,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                        foregroundColor: Colors.white,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Sonraki",
                                            style: context.textStyles.bodyMedium.copyWith(color: Colors.white),
                                          ),
                                          SizedBox(width: 12.w),
                                          Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 19.sp),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                      else
                        SizedBox(
                          width: 200.w,
                          height: 52.h,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Container(color: AppTheme.indigo),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    width: 200.w,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerRight,
                                        end: Alignment.centerLeft,
                                        colors: [
                                          Colors.white.withOpacity(0.20),
                                          Colors.white.withOpacity(0.0),
                                        ],
                                        stops: const [0.0, 1.0],
                                      ),
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(context,
                                    MaterialPageRoute(builder: (context)=> const SignIn()));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: EdgeInsets.zero,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    foregroundColor: Colors.white,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Hadi Başlayalım",
                                        style: context.textStyles.bodyMedium.copyWith(color: Colors.white),
                                      ),
                                      SizedBox(width: 12.w),
                                      Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 19.sp),
                                    ],
                                  ),
                                ),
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
        ],
      ),
    );
  }
}

class _SliderBlock extends StatelessWidget {
  final String imagePath;
  final String title;
  final String desc;
  final Animation<double> animation;

  const _SliderBlock({
    super.key,
    required this.imagePath,
    required this.title,
    required this.desc,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      key: ValueKey(imagePath + title),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 440.h,
          width: double.infinity,
          child: Image.asset(imagePath, fit: BoxFit.cover),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 10.h),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.textStyles.heading4Bold.copyWith(color: AppTheme.indigo),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 20.h, left: 29.w, right: 29.w),
          child: Text(
            desc,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(color: const Color(0xAD1A1C1E)),
          ),
        ),
      ],
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int index;
  final double dotSize;
  final double spacing;

  const _DotsIndicator({
    super.key,
    required this.count,
    required this.index,
    required this.dotSize,
    required this.spacing,
  }) : assert(count > 0);

  @override
  Widget build(BuildContext context) {
    final Color active = AppTheme.indigo;
    final Color inactive = AppTheme.indigo.withOpacity(0.5);
    final double totalWidth = (dotSize * count) + spacing * (count - 1);

    return SizedBox(
      width: totalWidth,
      height: dotSize,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(count, (i) {
          final bool isActive = i == index;
          return Container(
            width: dotSize,
            height: dotSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? active : inactive,
            ),
          );
        }),
      ),
    );
  }
}
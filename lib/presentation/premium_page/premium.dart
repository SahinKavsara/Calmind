// premium.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart'; // nav bar dosyası
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';

class Premium extends StatelessWidget {
  const Premium({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(child: Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,

      // NAV BAR: en alta hizalı
      bottomNavigationBar: SafeArea(
        top: false,
        child: SizedBox(
          height: 75,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              CustomBottomNavBar(
                items: const [
                  BottomNavItem(icon: Icons.home_outlined, label: 'Anasayfa'),
                  BottomNavItem(icon: Icons.mood_outlined, label: 'Modum'),
                  BottomNavItem(icon: Icons.groups_outlined, label: 'Topluluk'),
                  BottomNavItem(icon: Icons.person_outline, label: 'Profil'),
                ],
                currentIndex: 1,
                onItemSelected: (i) {},
                centerGapForFab: true,
              ),
              Positioned(
                top: -18,
                child: DiamondFAB(onPressed: () {}),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        top: false,
        bottom: false,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // --- FOTOĞRAF ---
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ShaderMask(
                shaderCallback: (rect) => LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.10),
                    Colors.black.withOpacity(0.36),
                    Colors.black,
                    Colors.black,
                    Colors.black.withOpacity(0.38),
                    Colors.black.withOpacity(0.12),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.06, 0.14, 0.36, 0.64, 0.86, 0.94, 1.0],
                ).createShader(rect),
                blendMode: BlendMode.dstIn,
                child: Image.asset(
                  'assets/images/premium.png',
                  width: 1.sw,
                  height: 600.h,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),

            // --- ÜST BAR ---
            Positioned(
              top: 66.h,
              left: 12.w,
              right: 12.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Çarpı: basınca önceki sayfaya döner
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 6,
                            offset: Offset(0, 2),
                            color: Color(0x14000000),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Iconify(
                        Mdi.close,
                        size: 22,
                        color: Color(0xFF9A94C9),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      'Tüm özelliklere sadece\n1 abonelikle sahip ol',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.of(context).heading6Bold.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        height: 1.2,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 40.w),
                ],
              ),
            ),

            // --- ÖZELLİKLER + PLANLAR + BUTON ---
            Positioned(
              top: 300.h,
              left: 16.w,
              right: 16.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FeatureItem(text: 'Sınırsız Gönderi'),
                  SizedBox(height: 12.h),
                  const _FeatureItem(text: 'Reklamsız Kullanım'),
                  SizedBox(height: 12.h),
                  const _FeatureItem(text: 'Haftalık Detaylı Rapor'),
                  SizedBox(height: 12.h),
                  const _FeatureItem(text: 'Tüm İçeriğin Kilidini Aç'),

                  SizedBox(height: 20.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _PlanCard(
                        borderColor: scheme.primary,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('3 Gün Ücretsiz',
                                style: AppTextStyles.of(context)
                                    .body2Bold
                                    .copyWith(fontSize: 14.sp)),
                            Text('99.99 ₺',
                                style: AppTextStyles.of(context)
                                    .heading4Bold
                                    .copyWith(fontSize: 29.sp)),
                            Text('AYLIK',
                                style: AppTextStyles.of(context)
                                    .body2Bold
                                    .copyWith(fontSize: 14.sp)),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: [
                          _PlanCard(
                            borderColor: scheme.primary,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('1199.99 ₺',
                                    style: AppTextStyles.of(context)
                                        .body2Bold
                                        .copyWith(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.redAccent,
                                      fontSize: 14.sp,
                                    )),
                                Text('593.99 ₺',
                                    style: AppTextStyles.of(context)
                                        .heading4Bold
                                        .copyWith(fontSize: 29.sp)),
                                Text('YILLIK',
                                    style: AppTextStyles.of(context)
                                        .body2Bold
                                        .copyWith(fontSize: 14.sp)),
                              ],
                            ),
                          ),
                          Positioned(
                            top: -14.h,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 6.h),
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                borderRadius: BorderRadius.circular(12.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: scheme.primary.withOpacity(0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Text(
                                '%50 Tasarruf Et',
                                style: AppTextStyles.of(context)
                                    .body2Bold
                                    .copyWith(color: Colors.white, fontSize: 14.sp),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 17.h),
                  Center(
                    child: _PremiumButton(
                      onPressed: () {
                        // istediğin aksiyonu bağla
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
    );

  }
}

class _FeatureItem extends StatelessWidget {
  final String text;
  const _FeatureItem({required this.text});

  @override
  Widget build(BuildContext context) {
    final ts = AppTextStyles.of(context).heading6Bold.copyWith(
      fontWeight: FontWeight.w700,
      fontSize: 20.sp,
      color: Colors.black87,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Iconify(
          Mdi.crown,
          size: 28,
          color: Color(0xFFFFC9A6),
        ),
        SizedBox(width: 10.w),
        Expanded(child: Text(text, style: ts)),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  final Color borderColor;
  final Widget child;
  const _PlanCard({required this.borderColor, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.w,
      height: 120.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.20),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }
}

// Premium Ol Butonu (tıklanabilir)
class _PremiumButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const _PremiumButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          right: 10.w,
          bottom: 4.h,
          child: Container(
            width: 220.w,
            height: 36.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.75),
                  blurRadius: 26,
                  spreadRadius: -6,
                  offset: const Offset(6, 10),
                ),
              ],
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20.r),
            onTap: onPressed ?? () {},
            child: Container(
              width: 280.w,
              height: 50.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    scheme.primary.withOpacity(0.90),
                    scheme.primary.withOpacity(0.65),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: scheme.primary.withOpacity(0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                'Premium Ol',
                textAlign: TextAlign.center,
                style: AppTextStyles.of(context).bodyBold.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

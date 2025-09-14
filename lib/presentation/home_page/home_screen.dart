import 'package:calmind/presentation/diary_page/vanished_diary.dart';
import 'package:calmind/presentation/library_page/main_library.dart';
import 'package:calmind/presentation/music_page/music1.dart';
import 'package:calmind/presentation/notifications/notifications.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';

import 'package:calmind/presentation/premium_page/premium.dart';
import 'package:calmind/presentation/music_page/music1.dart';
import 'package:calmind/presentation/mood_tracker_page/mood_page.dart';
import 'package:calmind/presentation/breathing_page/breathing1.dart';
import 'package:calmind/presentation/diary_page/main_diary.dart';
import 'package:calmind/presentation/meditation_page/meditation1.dart'; // <-- eklendi

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class GradientMenuCard extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final double? width;
  final double height;

  const GradientMenuCard({
    super.key,
    required this.child,
    required this.onTap,
    this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    const borderRadius = 8.0;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            gradient: LinearGradient(
              colors: [AppTheme.indigo, AppTheme.indigo.withOpacity(0.65)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: SizedBox(
            width: width,
            height: height,
            child: child,
          ),
        ),
      ),
    );
  }
}

class ImageMenuButton extends StatelessWidget {
  final String label;
  final String assetPath;
  final VoidCallback onTap;
  final double? width;
  final double height;
  final TextStyle textStyle;

  const ImageMenuButton({
    super.key,
    required this.label,
    required this.assetPath,
    required this.onTap,
    this.width,
    this.height = 50,
    this.textStyle = const TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFF2F1F4),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              assetPath,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 6.w),
            Text(label, style: textStyle),
          ],
        ),
      ),
    );
  }
}

class RelaxCard extends StatelessWidget {
  final String imagePath;
  final String tag;
  final String title;
  final String duration;
  final VoidCallback onTap;
  final double width;
  final double imageHeight;

  const RelaxCard({
    super.key,
    required this.imagePath,
    required this.tag,
    required this.title,
    required this.duration,
    required this.onTap,
    this.width = 120,
    this.imageHeight = 120,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: width,
        height: 210.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                imagePath,
                height: imageHeight,
                width: width,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppTheme.peach,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                tag,
                style: AppTextStyles.of(context).captionMedium,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.of(context).captionBold,
            ),
            SizedBox(height: 4.h),
            Text(
              duration,
              style: AppTextStyles.of(context).captionLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];

  @override
  Widget build(BuildContext context) {
    return
    SafeArea(
      child: Scaffold(
        extendBody: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header section
                    SizedBox(
                      height: 64.h,
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 12.h, right: 16.5.w, bottom: 17.h),
                            child: SizedBox(
                              height: 40.h,
                              width: 40.w,
                              child: Image.asset("assets/icons/avatar.png"),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                              child: Text(
                                "Merhaba, Sedat",
                                style: AppTextStyles.of(context).bodyBold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 12.91.h, bottom: 12.91.h, right: 8.w),
                            child: SizedBox(
                              height: 38.18.h,
                              width: 38.18.w,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  side: BorderSide(color: Colors.grey.shade300, width: 1.w),
                                  padding: EdgeInsets.all(12.r),
                                ),
                                onPressed: () {},
                                child: SizedBox(
                                  height: 20.h,
                                  width: 20.w,
                                  child: Iconify(Mdi.chart_line, color: AppTheme.newBlack,),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 12.91.h, bottom: 12.91.h),
                            child: SizedBox(
                              height: 38.18.h,
                              width: 38.18.w,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  side: BorderSide(color: Colors.grey.shade300, width: 1.w),
                                  padding: EdgeInsets.all(12.r),
                                ),
                                onPressed: () {
                                  Navigator.of(context, rootNavigator: true).push(
                                    MaterialPageRoute(builder: (_) => const NotificationPage()),
                                  );
                                },
                                child: SizedBox(
                                    height: 20.h,
                                    width: 20.w,
                                    child: Iconify(Mdi.bell, color: AppTheme.newBlack,)
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Question text
                    Text(
                      "Bugün nasıl hissediyorsun?",
                      style: AppTextStyles.of(context).heading6Regular.copyWith(color: Colors.black),
                    ),

                    SizedBox(height: 12.h),

                    // Mood selector
                    Container(
                      height: 85.h,
                      decoration: BoxDecoration(
                        color: const Color(0XFFFAF9F9),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildMoodItem("assets/icons/cok_mutlu.png", "Çok Mutlu"),
                          _buildMoodItem("assets/icons/mutlu.png", "Mutlu"),
                          _buildMoodItem("assets/icons/orta.png", "Orta"),
                          _buildMoodItem("assets/icons/mutsuz.png", "Mutsuz"),
                          _buildMoodItem("assets/icons/cok_mutsuz.png", "Çok Mutsuz"),
                        ],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Menu cards section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GradientMenuCard(
                          height: 98.h,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true).push(
                              MaterialPageRoute(builder: (_) => const Meditation1Page()),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(left: 12.w),
                                  child: Text(
                                    "Meditasyon Yap",
                                    style: AppTextStyles.of(context)
                                        .heading6Bold
                                        .copyWith(color: AppTheme.white),
                                  ),
                                ),
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8.r),
                                  bottomRight: Radius.circular(8.r),
                                ),
                                child: Image.asset(
                                  "assets/images/meditation.png",
                                  height: 98.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                child: GradientMenuCard(
                                  height: 212.h,
                                  onTap: () {
                                    Navigator.of(context, rootNavigator: true).push(
                                      MaterialPageRoute(builder: (_) => const Breathing1Page()),
                                    );
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(top: 12.h, left: 8.w),
                                        child: Text(
                                          "Nefes Egzersizi Yap",
                                          style: AppTextStyles.of(context)
                                              .heading6Bold
                                              .copyWith(color: AppTheme.white),
                                        ),
                                      ),
                                      Image.asset("assets/images/nefes_egzersiz.png"),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    GradientMenuCard(
                                      height: 100.h,
                                      onTap: () {
                                        Navigator.of(context, rootNavigator: true).push(
                                          MaterialPageRoute(builder: (_) => const MusicHomePage()),
                                        );
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.only(left: 8.w),
                                              child: Text(
                                                "Müzikler",
                                                style: AppTextStyles.of(context)
                                                    .heading6Bold
                                                    .copyWith(color: AppTheme.white),
                                              ),
                                            ),
                                          ),
                                          ClipRRect(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(8.r),
                                              bottomRight: Radius.circular(8.r),
                                            ),
                                            child: Image.asset(
                                              "assets/images/keyboard.png",
                                              height: 100.h,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    GradientMenuCard(
                                      height: 100.h,
                                      onTap: () {
                                        Navigator.of(context, rootNavigator: true).push(
                                          MaterialPageRoute(builder: (_) => const MoodPage()),
                                        );
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                "Duygu Takibi",
                                                style: AppTextStyles.of(context)
                                                    .heading6Bold
                                                    .copyWith(color: AppTheme.white),
                                              ),
                                            ),
                                          ),
                                          ClipRRect(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(8.r),
                                              bottomRight: Radius.circular(8.r),
                                            ),
                                            child: Image.asset(
                                              "assets/images/duygu_takibi.png",
                                              height: 100.h,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    GradientMenuCard(
                      height: 98.h,
                      onTap: () {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(builder: (_) => const Meditation1Page()),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: 12.w),
                              child: Text(
                                "Topluluğa Katıl",
                                style: AppTextStyles.of(context)
                                    .heading6Bold
                                    .copyWith(color: AppTheme.white),
                              ),
                            ),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8.r),
                              bottomRight: Radius.circular(8.r),
                            ),
                            child: Image.asset(
                              "assets/images/Community.png",
                              height: 98.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Bottom menu buttons
                    Row(
                      children: [
                        Expanded(
                          child: ImageMenuButton(
                            height: 62.h,
                            label: "Günlük",
                            assetPath: "assets/icons/gunluk.png",
                            onTap: () {
                              Navigator.of(context, rootNavigator: true).push(
                                MaterialPageRoute(
                                    builder: (_) => const KaybolanGunlukApp()),
                              );
                            },
                            textStyle: AppTextStyles.of(context)
                                .heading6Medium
                                .copyWith(
                                  color: const Color(0XFF573926),
                                ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: ImageMenuButton(
                            height: 62.h,
                            label: "Kütüphane",
                            assetPath: "assets/icons/kutuphane.png",
                            onTap: () {
                              Navigator.of(context, rootNavigator: true).push(
                                MaterialPageRoute(
                                    builder: (_) => const KutuphaneSayfasi()),
                              );
                            },
                            textStyle: AppTextStyles.of(context)
                                .heading6Medium
                                .copyWith(
                                  color: const Color(0XFF573926),
                                ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Quote section
                    InkWell(
                      onTap: () => debugPrint("Makale Tıklandı"),
                      borderRadius: BorderRadius.circular(16.r),
                      child: Container(
                        width: double.infinity,
                        height: 79.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: const Color(0XFFF8F6F6),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  "Buraya ünlü psikologların sözleri günlük olarak sırayla gelecek.",
                                  style: AppTextStyles.of(context).bodyRegular,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Iconify(MaterialSymbols.format_quote_rounded,color:AppTheme.newBlack),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 16.h),
                    // Relax section
                    Text(
                      "Sakinleşmek için",
                      style: AppTextStyles.of(context).heading6Medium,
                    ),
                    SizedBox(height: 12.h),
                    SizedBox(
                      height: 230.h,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            RelaxCard(
                              imagePath: "assets/images/muzik.png",
                              tag: "Müzik",
                              title: "Soothing Soundscape",
                              duration: "50 Dakika",
                              onTap: () {
                                Navigator.of(context, rootNavigator: true).push(
                                  MaterialPageRoute(builder: (_) => const MusicHomePage()),
                                );
                              },
                            ),
                            SizedBox(width: 12.w),
                            RelaxCard(
                              imagePath: "assets/images/nefes.png",
                              tag: "Nefes",
                              title: "Quick Breathing Exercise",
                              duration: "2 Dakika",
                              onTap: () {
                                Navigator.of(context, rootNavigator: true).push(
                                  MaterialPageRoute(builder: (_) => const Breathing1Page()),
                                );
                              },
                            ),
                            SizedBox(width: 12.w),
                            RelaxCard(
                              imagePath: "assets/images/meditasyon.png",
                              tag: "Meditasyon",
                              title: "Guided Meditation",
                              duration: "8 Dakika",
                              onTap: () {
                                Navigator.of(context, rootNavigator: true).push(
                                  MaterialPageRoute(builder: (_) => const Meditation1Page()),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Premium section
                    InkWell(
                      onTap: ()  {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(builder: (_) => const Premium()),
                        );
                      },
                      borderRadius: BorderRadius.circular(10.r),
                      child: Container(
                        width: double.infinity,
                        height: 152.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          gradient: LinearGradient(
                            colors: [AppTheme.indigo, AppTheme.indigo.withOpacity(0.60)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 23.12.h, left: 20.w, bottom: 14.88.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Premium Plana Geç",
                                      style: AppTextStyles.of(context).heading6Bold.copyWith(color: Colors.white),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      "Daha fazla özelliğe ulaşmak için premium üyelik satın al",
                                      style: AppTextStyles.of(context).captionRegular.copyWith(color: Colors.white),
                                    ),
                                    SizedBox(height: 12.h),
                                    Row(
                                      children: [
                                        Text(
                                          "Avantajları Öğren",
                                          style: AppTextStyles.of(context).bodyBold.copyWith(color: Colors.white),
                                        ),
                                        SizedBox(width: 6.w),
                                        Image.asset("assets/icons/arrow-back.png"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 44.h, right: 28.w),
                              child: Image.asset("assets/icons/premium_icon.png"),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height:70.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: DiamondFAB(
        onPressed: () => debugPrint("Plus tapped"),
      ),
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
    );

  }

  Widget _buildMoodItem(String assetPath, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => print("$label Tıklandı"),
          child: Image.asset(assetPath),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: AppTextStyles.of(context).captionMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
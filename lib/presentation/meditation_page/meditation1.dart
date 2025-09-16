

import 'package:calmind/presentation/meditation_page/meditation_detail.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/ph.dart';

class Meditation1Page extends StatefulWidget {
  const Meditation1Page({super.key});

  @override
  State<Meditation1Page> createState() => _Meditation1PageState();
}


class MeditationImageCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String duration;
  final String category;
  final VoidCallback onTap;

  const MeditationImageCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260.h,
      width: 343.w,
      child: Container(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          splashColor: Colors.black12,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 150.h,
                  width: 343.w,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(
                  height: 110.h,
                  width: 343.h, // (Sen nasıl yazdıysan öyle bıraktım)
                  child: Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                      color: Color(0xFF333333),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8, top: 12, right: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.of(context)
                                .heading6Bold
                                .copyWith(color: Colors.white),
                          ),
                          Text(
                            subtitle,
                            style: AppTextStyles.of(context)
                                .captionRegular
                                .copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              SizedBox(
                                height: 20.h,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppTheme.peach,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        duration,
                                        style: const TextStyle(
                                          fontSize: 8,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                height: 20.h,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppTheme.peach,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        category,
                                        style: const TextStyle(
                                          fontSize: 8,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




class MeditationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String duration;
  final String category;
  final VoidCallback onTap;

  const MeditationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 136.h,
      width: 310.w,
      child: Container(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          splashColor: Colors.black12,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.indigo, AppTheme.indigo.withOpacity(0.64)],
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 63.h,
                          width: 230.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title,
                                  style: AppTextStyles.of(context).heading6Bold),
                              const SizedBox(height: 5),
                              Text(subtitle,
                                  style:
                                      AppTextStyles.of(context).captionMedium),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Padding(
                        padding: const EdgeInsets.only(top:9.5),
                        child: Iconify(
                          Mdi.play_circle,
                          size: 44,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      SizedBox(
                        height: 23.h,
                        child: Container(
                          decoration: BoxDecoration(
                              color: AppTheme.newBlack,
                              borderRadius: BorderRadius.circular(10)),
                          child: Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(duration,
                                  style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    color: Colors.white,
                                  )),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 23.h,
                        child: Container(
                          decoration: BoxDecoration(
                              color: AppTheme.newBlack,
                              borderRadius: BorderRadius.circular(10)),
                          child: Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(category,
                                  style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    color: Colors.white,
                                  )),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}



class GradientChoiceChips extends StatefulWidget {
  final List<String> labels;
  final int initialIndex;
  final ValueChanged<int>? onChanged;
  final double height;   // chip yüksekliği
  final double spacing;  // chipler arası boşluk

  const GradientChoiceChips({
    super.key,
    required this.labels,
    this.initialIndex = 0,
    this.onChanged,
    this.height = 24,
    this.spacing = 12,
  });

  @override
  State<GradientChoiceChips> createState() => _GradientChoiceChipsState();
}

class _GradientChoiceChipsState extends State<GradientChoiceChips> {
  late int _index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity, // <-- genişlik kısıtı ver
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        primary: false,                // parent scroll varsa
        shrinkWrap: true,              // layout ölçümü için
        physics: const BouncingScrollPhysics(),
        itemCount: widget.labels.length,
        separatorBuilder: (_, __) => SizedBox(width: widget.spacing),
        itemBuilder: (context, i) {
          final selected = i == _index;
          return _Chip(
            label: widget.labels[i],
            selected: selected,
            onTap: () {
              if (_index == i) return;
              setState(() => _index = i);
              widget.onChanged?.call(i);
            },
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(4),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        constraints: const BoxConstraints(minWidth: 64), // yazı sığsın
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          gradient: selected
              ? LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [AppTheme.indigo, AppTheme.indigo.withOpacity(0.64)],
                )
              : null,
          color: selected ? null : Colors.white,
          border: selected ? null : Border.all(color: Colors.black26, width: 1),
          boxShadow: selected
              ? [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.of(context).captionMedium
          ),
        ),
      ),
    );
  }
}


class _Meditation1PageState extends State<Meditation1Page> {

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
      SafeArea(child:
      Scaffold(
          extendBody: true,
        floatingActionButton:
        HeroMode(
          enabled: false,
          child:  DiamondFAB(
          onPressed: () => debugPrint("Plus tapped"),
          backgroundColor: AppTheme.indigo, // opsiyonel
          // child: Icon(Icons.add, color: Colors.white), // opsiyonel
        ),),


        floatingActionButtonLocation:
        FloatingActionButtonLocation.centerDocked,

        // Alt bar (FAB oyuğu olan)
        bottomNavigationBar: CustomBottomNavBar(
          items: _items,
          currentIndex: _index,
          onItemSelected: (i) => setState(() => _index = i),
          centerGapForFab: true,                 // ortada oyuk açılsın
          activeColor: AppTheme.indigo,
          inactiveColor: AppTheme.indigo.withOpacity(0.4),
          underlineColor: AppTheme.indigo,
        ),

        body: Padding(
          padding: const EdgeInsets.only(left: 16,right: 16,bottom: 40),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Container(
                    height: 39.h,
                    width: 343.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Iconify(Mdi.arrow_left_circle_outline,color: AppTheme.indigo,),
                        Text("Meditasyon",style: AppTextStyles.of(context).heading4Bold.copyWith(color: AppTheme.indigo),),
                        Iconify(MaterialSymbols.search_rounded,color: AppTheme.indigo,)

                      ],
                    ),
                  ),
                ),
                GradientChoiceChips(
                  labels: ["Hepsi", "Rahatlama", "Uyku", "Odaklanma"],
                  initialIndex:0,
                  onChanged: (i){
                  },
                ),
                const SizedBox(height: 24,),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      MeditationCard(
                        title: "Body Scan Meditation",
                        subtitle: "Gradually focus on your body to release tension and promote relaxation.",
                        duration: "20 Dakika",
                        category: "Odaklanma",
                        onTap: () => print("1. Kart tıklandı"),
                      ),
                      const SizedBox(width: 12), // kartlar arası boşluk
                      MeditationCard(
                        title: "Breathing Exercise",
                        subtitle: "Short practice to calm your mind and body.",
                        duration: "10 Dakika",
                        category: "Nefes",
                        onTap: () => print("2. Kart tıklandı"),
                      ),
                      const SizedBox(width: 12),
                      MeditationCard(
                        title: "Guided Relaxation",
                        subtitle: "Release tension step by step with guidance.",
                        duration: "15 Dakika",
                        category: "Rahatlama",
                        onTap: () => print("3. Kart tıklandı"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16,),
                Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Senin İçin",style: AppTextStyles.of(context).heading6Bold.copyWith(color: Colors.black),)),
                const SizedBox(height: 6,),
                Column(
                  children: [
                    MeditationImageCard(
                      imagePath: "assets/images/meditation_kadin1.png",
                      title: "Chakra Meditation",
                      subtitle: "Focus on balancing and aligning your body's energy centers for overall well-being.",
                      duration: "20 Dakika",
                      category: "Odaklanma",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MeditationDetail(
                              imagePath: "assets/images/meditation_kadin1.png",
                              title: "Chakra Meditation",
                              subtitle: "Focus on balancing and aligning your body's energy centers for overall well-being.",
                              duration: "20 Dakika",
                              category: "Odaklanma",
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    MeditationImageCard(
                        imagePath: "assets/images/meditation_kadin2.png",
                        title: "Loving-Kindness Meditation",
                        subtitle: "Practice sending love and kindness to yourself and others to enhance compassion and emotional well-being.",
                        duration: "20 Dakika",
                        category: "Odaklanma",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MeditationDetail(
                                imagePath: "assets/images/meditation_kadin2.png",
                                title: "Loving-Kindness Meditation",
                                subtitle: "Practice sending love and kindness to yourself and others to enhance compassion and emotional well-being.",
                                duration: "20 Dakika",
                                category: "Odaklanma",
                              ),
                            ),
                          );
                        }
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      )
      );
  }
}
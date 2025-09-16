import 'dart:async';

import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/bi.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/mdi.dart';

class MeditationDetail extends StatefulWidget {
    final String imagePath;
    final String title;
    final String subtitle;
    final String duration;
    final String category;
  const MeditationDetail({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.category,
  });

  @override
  State<MeditationDetail> createState() => _MeditationDetailState();
}

class _MeditationDetailState extends State<MeditationDetail> {


Widget _timeText(double seconds) {
  final s = seconds.round();
  final mPart = (s ~/ 60).toString();
  final sPart = (s % 60).toString().padLeft(2, '0');
  return Text(
    "$mPart:$sPart",
    style: AppTextStyles.of(context).captionMedium.copyWith(color: Colors.black87),
  );
}

  // ---- Simülasyon için oynatıcı durumları ----
bool _isPlaying = false;
double _position = 0;          // saniye
double _duration = 15 * 60.0;  // örnek toplam süre: 15 dk
Timer? _tick;

@override
void initState() {
  super.initState();
  // Gerekirse burada başlangıç konumu/uzunluğu set edebilirsin.
}

@override
void dispose() {
  _tick?.cancel(); // timer'ı mutlaka iptal et
  super.dispose();
}

void _togglePlay() {
  if (_isPlaying) {
    // Pause
    _tick?.cancel();
    setState(() => _isPlaying = false);
  } else {
    // Play: her 1 sn'de +1 saniye ilerlet
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _position = (_position + 1).clamp(0, _duration);
        if (_position >= _duration) {
          _tick?.cancel();
          _isPlaying = false;
        }
      });
    });
    setState(() => _isPlaying = true);
  }
}


void _seekTo(double v) {
  setState(() => _position = v.clamp(0, _duration));
}




  int _index = 0;

  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ortadaki baklava FAB
      floatingActionButton:
      HeroMode(
        enabled: false,
        child: DiamondFAB(
        onPressed: () => debugPrint("Plus tapped"),
        backgroundColor: AppTheme.indigo, // opsiyonel
        // child: Icon(Icons.add, color: Colors.white), // opsiyonel
      ),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppTheme.indigo,AppTheme.indigo.withOpacity(0.65)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top:16),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Iconify(Mdi.arrow_left_circle_outline,size: 32,)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 19),
                      child: Center(
                        child: Text(
                          widget.title
                          ,style: AppTextStyles.of(context).heading6Bold,),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12.91),
                      child: SizedBox(
                        height: 38.8.h,
                        width: 38.18.w,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Iconify(Mdi.heart))),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 31,),

                SizedBox(
                  height: 426.h,
                  width: 343.w,
                  child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 240.h,
                              width: 343.w,
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8)
                                ),
                                child: Image.asset(
                                  widget.imagePath,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 180.h,
                              width: 343.w, // (Sen nasıl yazdıysan öyle bıraktım)
                              child: Container(
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                  color: Color(0xFF333333),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8, top: 47, right: 30),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.title,
                                        style: AppTextStyles.of(context)
                                            .heading6Bold
                                            .copyWith(color: Colors.white),
                                      ),
                                      const SizedBox(height: 16,),
                                      Text(
                                        widget.subtitle,
                                        style: AppTextStyles.of(context)
                                            .captionRegular
                                            .copyWith(color: Colors.white),
                                      ),
                                      const SizedBox(height: 24.5),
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
                                                    widget.duration,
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
                                                    widget.category,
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
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      
                  ),
                ),
                const SizedBox(height: 28),

// İlerleme barı (Slider)
SliderTheme(
  data: SliderTheme.of(context).copyWith(
    trackHeight: 10,                        // bar yüksekliği
    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
    overlayShape: const RoundSliderOverlayShape(overlayRadius: 18),
    activeTrackColor: Color(0xFF333333),       // aktif kısım
    inactiveTrackColor: Colors.white,       // pasif kısım
    thumbColor: Color(0xFF333333),             // topuz
    overlayColor: Colors.black26,           // topuz çevresi
  ),
  child: Slider(
    min: 0,
    max: _duration,
    value: _position.clamp(0, _duration),
    onChanged: (v) {
      setState(() => _position = v);
      // TODO: ses/meditasyon oynatıcısına seek(v) gönderebilirsin
    },
  ),
),

const SizedBox(height: 16),

// Süre + Kontroller
Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    // Solda geçen süre
    Padding(
      padding: const EdgeInsets.only(left: 31.5),
      child: _timeText(_position),
    ),

    // 10 sn geri
    IconButton(
      onPressed: () {
        setState(() => _position = (_position - 10).clamp(0, _duration));
      },
      icon: const Iconify(MaterialSymbols.replay_10_rounded,size: 40,color: Color(0xFF333333),),
    ),

    // Oynat/Duraklat
    InkWell(
      onTap: _togglePlay, // <— burayı değiştirdik
      borderRadius: BorderRadius.circular(28),
      child: Container(
        height: 72,
        width: 72,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Iconify(
          _isPlaying
              ? MaterialSymbols.pause_circle_rounded  // <— oynarken duraklat
              : MaterialSymbols.play_circle_rounded,  // <— dururken oynat
          color: const Color(0xFF333333),
          size: 72,
        ),
      ),
    ),

    // 10 sn ileri
    IconButton(
      onPressed: () {
        setState(() => _position = (_position + 10).clamp(0, _duration));
      },
      icon: const Iconify(MaterialSymbols.forward_10,size: 40,color: Color(0xFF333333),),
    ),

    // Sağda toplam süre
    Padding(
      padding: const EdgeInsets.only(right: 31.5),
      child: _timeText((_duration - _position).clamp(0, _duration)),

    ),
  ],
),


              ],
            ),
          ), 
          ),
      ),
    );
    
  }
}
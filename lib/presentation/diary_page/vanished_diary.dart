import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:characters/characters.dart'; // String.characters için

void main() {
  runApp(const KaybolanGunlukApp());
}

class KaybolanGunlukApp extends StatelessWidget {
  const KaybolanGunlukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kaybolan Günlük',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const DisappearingDiaryPage(),
    );
  }
}

class DisappearingDiaryPage extends StatefulWidget {
  const DisappearingDiaryPage({super.key});

  @override
  State<DisappearingDiaryPage> createState() => _DisappearingDiaryPageState();
}

class _DisappearingDiaryPageState extends State<DisappearingDiaryPage> {
  final _controller = TextEditingController();

  // Yazılan her karakter zaman damgasıyla (sadece RAM’de)
  final List<_TimedChar> _buffer = [];

  late final Timer _gc; // görünüm/silme tik’i
  bool _programmaticUpdate = false;

  // Silinme ayarları (akıcı his için kısa TTL + hızlı tik)
  Duration _ttl = const Duration(milliseconds: 900);
  static const _tick = Duration(milliseconds: 50);

  // Döküş Barı (0..1) — yazınca artar, ara verince azalır
  double _engage = 0.0;
  static const double _engagePerChar = 0.08; // tuş başına dolma
  static const double _decayPerSecond = 0.18; // saniyede boşalma
  static const double _floor = 0.02; // tamamen sönmesin

  DateTime _lastBeat = DateTime.now();

  // TTL modları: Anında(~0.9s), 2s, 5s
  final List<bool> _ttlSelected = [true, false, false];

  @override
  void initState() {
    super.initState();
    _lastBeat = DateTime.now();
    _gc = Timer.periodic(_tick, (_) => _tickFrame());
  }

  @override
  void dispose() {
    _gc.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _tickFrame() {
    final now = DateTime.now();
    final dt = now.difference(_lastBeat).inMilliseconds / 1000.0;
    _lastBeat = now;

    // 1) Görünür metin: TTL dolmayanlar kalsın
    final visible = StringBuffer();
    for (final c in _buffer) {
      if (now.difference(c.t) < _ttl) {
        visible.write(c.ch);
      }
    }
    final newText = visible.toString();

    if (_controller.text != newText) {
      _programmaticUpdate = true;
      _controller.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
      _programmaticUpdate = false;
    }

    // 2) Belleği ufalt: baştan tamamen düşenleri at
    final firstAliveIndex =
        _buffer.indexWhere((c) => now.difference(c.t) < _ttl);
    if (firstAliveIndex > 0) {
      _buffer.removeRange(0, firstAliveIndex);
    }

    // 3) Bar decay (yazmayı bırakınca yavaşça boşalsın)
    _engage -= _decayPerSecond * dt;
    if (_engage < _floor) _engage = _floor;
    if (_engage > 1.0) _engage = 1.0;

    if (mounted) setState(() {});
  }

  void _onChanged(String currentVisibleText) {
    if (_programmaticUpdate) return;

    final now = DateTime.now();
    final visibleChars =
        _buffer.where((c) => now.difference(c.t) < _ttl).toList();
    final currentVisible = visibleChars.map((e) => e.ch).join();

    if (currentVisibleText == currentVisible) return;

    // En uzun ortak prefix
    final lcp = _longestCommonPrefixLen(currentVisible, currentVisibleText);

    // Silinen kısım (backspace vb.)
    final toDelete = currentVisible.length - lcp;
    if (toDelete > 0) {
      int removed = 0;
      for (int i = _buffer.length - 1; i >= 0 && removed < toDelete; i--) {
        if (now.difference(_buffer[i].t) < _ttl) {
          _buffer.removeAt(i);
          removed++;
        }
      }
      // Silme de “döküş” — barı az da olsa etkilesin
      _bumpEngage(toDelete * (_engagePerChar * 0.5));
    }

    // Eklenen kısım
    final appended = currentVisibleText.substring(lcp);
    if (appended.isNotEmpty) {
      final count = appended.characters.length;
      for (final ch in appended.characters) {
        _buffer.add(_TimedChar(ch, DateTime.now()));
      }
      _bumpEngage(count * _engagePerChar);
    }
  }

  void _bumpEngage(double amount) {
    _engage += amount;
    if (_engage > 1.0) _engage = 1.0;
  }

  int _longestCommonPrefixLen(String a, String b) {
    final minLen = a.length < b.length ? a.length : b.length;
    int i = 0;
    while (i < minLen && a.codeUnitAt(i) == b.codeUnitAt(i)) {
      i++;
    }
    return i;
  }

  void _setTtl(int index) {
    setState(() {
      for (int i = 0; i < _ttlSelected.length; i++) {
        _ttlSelected[i] = i == index;
      }
      switch (index) {
        case 0:
          _ttl = const Duration(milliseconds: 900); // akışkan “anında”
          break;
        case 1:
          _ttl = const Duration(seconds: 2);
          break;
        case 2:
          _ttl = const Duration(seconds: 5);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 64,
        title: const Text('Kaybolan Günlük',
            style: TextStyle(fontWeight: FontWeight.w700)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.00, 0.05),
              end: Alignment(1.00, 1.00),
              colors: [Color(0xFF687FE5), Color(0xA3687FE5)],
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.00, 0.05),
            end: Alignment(1.00, 1.00),
            colors: [Color(0xFF687FE5), Color(0xA3687FE5)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, isSmall ? 8 : 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Bilgi kartı
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    'Yazdıkça boşal, rahatla. Her karakter kısa süre sonra kendiliğinden silinir. Kayıt tutulmaz.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Daha smooth Döküş Barı
                DischargeBarSmooth(value: _engage),

                const SizedBox(height: 8),

                // Hız (TTL) seçimi
                Align(
                  alignment: Alignment.centerRight,
                  child: ToggleButtons(
                    isSelected: _ttlSelected,
                    onPressed: _setTtl,
                    borderRadius: BorderRadius.circular(10),
                    selectedColor: Colors.white,
                    color: Colors.white70,
                    fillColor: Colors.white.withOpacity(0.15),
                    children: const [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('Anında'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('2 sn'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('5 sn'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Metin alanı
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.25)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: _controller,
                      onChanged: _onChanged,
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      cursorColor: Colors.white,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        height: 1.4,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Yaz… (yazdıkça bar dolacak, ara verince yumuşakça boşalacak)',
                        hintStyle: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Gizlilik + Temizle
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Gizlilik: Metin dosyaya yazılmaz; sadece geçici bellekte işlenir.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        _buffer.clear();
                        _onChanged('');
                        _engage = _floor;
                        _tickFrame();
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.white),
                      child: const Text('Şimdi Temizle'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),

      // Alt bar (dummy)
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Colors.white,
          textTheme:
              Theme.of(context).textTheme.apply(bodyColor: const Color(0xFF687FE5)),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF687FE5),
          unselectedItemColor: const Color(0x80687FE5),
          selectedLabelStyle:
              const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          unselectedLabelStyle:
              const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          items: const [
            BottomNavigationBarItem(
                icon: SizedBox(width: 0, height: 0), label: 'Anasayfa'),
            BottomNavigationBarItem(
                icon: SizedBox(width: 0, height: 0), label: 'Modum'),
            BottomNavigationBarItem(
                icon: SizedBox(width: 0, height: 0), label: 'Topluluk'),
            BottomNavigationBarItem(
                icon: SizedBox(width: 0, height: 0), label: 'Profil'),
          ],
          currentIndex: 0,
          onTap: (_) {},
        ),
      ),
    );
  }
}

/// Daha smooth dolup boşalan, hoş bir “döküş barı”
class DischargeBarSmooth extends StatelessWidget {
  final double value; // 0..1
  const DischargeBarSmooth({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final bg = Colors.white.withOpacity(0.16);
    final border = Colors.white.withOpacity(0.25);

    return Container(
      height: 14,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
        boxShadow: [
          // hafif arka parıltı
          BoxShadow(
            color: Colors.white.withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxW = constraints.maxWidth;

          return TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: 0,
              end: value.clamp(0.0, 1.0),
            ),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            builder: (context, animVal, _) {
              final w = animVal * maxW;

              return Stack(
                children: [
                  // dolu kısım (yumuşak gradient + glow)
                  Container(
                    width: w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.white.withOpacity(0.95),
                          Colors.white.withOpacity(0.78),
                          Colors.white.withOpacity(0.60),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.25),
                          blurRadius: 16,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                  ),

                  // uca küçük “kapsül/dot” — daha hoş akış hissi
                  if (w > 6)
                    Positioned(
                      left: w - 6,
                      top: 2,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutBack,
                        width: 10 + 2 * math.sin(animVal * math.pi),
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.35),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),

                  // üst cam efekti (çok hafif)
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withOpacity(0.20),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _TimedChar {
  final String ch;
  final DateTime t;
  _TimedChar(this.ch, this.t);
}
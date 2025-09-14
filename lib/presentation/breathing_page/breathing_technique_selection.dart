import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'breathing_exercise_page.dart';

/// BreathingTechniqueSelectionPage
/// ---------------------------------------------------------------------------
/// "Breathing Exercise" teknik seçim ekranı.
/// - Kullanıcı teknik ve süre seçebilir.
/// - Apple HIG esintili temiz tasarım.
/// - Dropdown'lar ve büyük "Start Exercise" butonu.
class BreathingTechniqueSelectionPage extends StatefulWidget {
  const BreathingTechniqueSelectionPage({super.key});

  @override
  State<BreathingTechniqueSelectionPage> createState() =>
      _BreathingTechniqueSelectionPageState();
}

class _BreathingTechniqueSelectionPageState
    extends State<BreathingTechniqueSelectionPage> {
  String _selectedTechnique = '4-7-8 Nefes Alma';
  String _selectedSessionLength = '5 Dakika';

  final List<String> _techniques = [
    '4-7-8 Nefes Alma',
    '4-4-4-4 (Kutu) Tekniği',
    'Derin Nefes Alma',
    'Alternatif Burun',
  ];

  final List<String> _sessionLengths = [
    '2 Dakika',
    '5 Dakika',
    '10 Dakika',
    '15 Dakika',
    '20 Dakika',
  ];

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);

    // Debug print (kural gereği fonksiyon adını ekleyelim)
    // ignore: avoid_print
    print('[BreathingTechniqueSelectionPage.build]');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Nefes Egzersizi',
          style: styles.heading5Bold.copyWith(
            color: AppTheme.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // ignore: avoid_print
              print('[BreathingTechniqueSelectionPage.build] menu_tap');
            },
            icon: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.indigo.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.more_horiz,
                color: AppTheme.indigo,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Breathing illustration
              Expanded(
                flex: 2,
                child: Center(
                  // Responsive illustration using LayoutBuilder
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Kullanılabilir genişliğin %70'i kadar bir halka çapı; 220–320 aralığına sabitle
                      final double maxSide = constraints.maxWidth;
                      final double ringSize =
                          maxSide.clamp(220.0, 360.0) * 0.80;
                      final double ring2 = ringSize * 0.85;
                      final double ring3 = ringSize * 0.68;
                      final double noseSize =
                          ringSize * 0.45; // burun görsel boyutu
                      final double stroke =
                          (ringSize / 200) * 2.2; // kalınlık ölçekli

                      return Container(
                        width: ringSize,
                        height: ringSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.indigo.withOpacity(0.06),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer circle
                            Container(
                              width: ringSize,
                              height: ringSize,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppTheme.indigo.withOpacity(0.35),
                                  width: stroke,
                                ),
                              ),
                            ),
                            // Middle circle
                            Container(
                              width: ring2,
                              height: ring2,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppTheme.indigo.withOpacity(0.50),
                                  width: stroke,
                                ),
                              ),
                            ),
                            // Inner circle
                            Container(
                              width: ring3,
                              height: ring3,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppTheme.indigo.withOpacity(0.70),
                                  width: stroke,
                                ),
                              ),
                            ),
                            // Nose icon (asset)
                            Image.asset(
                              'assets/icons/nose_icon.png',
                              width: noseSize,
                              height: noseSize,
                              color: AppTheme.indigo,
                            ),
                            // Breathing arrows
                            Positioned(
                              bottom: ringSize * 0.08,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(width: ringSize * 0.02),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Technique selection
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Teknik',
                    style: styles.bodyRegular.copyWith(
                      color: AppTheme.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: AppTheme.indigo.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedTechnique,
                        isExpanded: true,
                        style:
                            styles.bodyRegular.copyWith(color: AppTheme.black),
                        items: _techniques.map((String technique) {
                          return DropdownMenuItem<String>(
                            value: technique,
                            child: Text(technique),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() {
                              _selectedTechnique = newValue;
                            });
                            // ignore: avoid_print
                            print(
                                '[BreathingTechniqueSelectionPage.build] technique_changed: $newValue');
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Session length selection
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Oturum Süresi',
                    style: styles.bodyRegular.copyWith(
                      color: AppTheme.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: AppTheme.indigo.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedSessionLength,
                        isExpanded: true,
                        style:
                            styles.bodyRegular.copyWith(color: AppTheme.black),
                        items: _sessionLengths.map((String length) {
                          return DropdownMenuItem<String>(
                            value: length,
                            child: Text(length),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() {
                              _selectedSessionLength = newValue;
                            });
                            // ignore: avoid_print
                            print(
                                '[BreathingTechniqueSelectionPage.build] session_length_changed: $newValue');
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Start Exercise button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // ignore: avoid_print
                    print(
                        '[BreathingTechniqueSelectionPage.build] start_exercise_tap');
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => BreathingExercisePage(
                          technique: _selectedTechnique,
                          sessionLength: _selectedSessionLength,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.indigo,
                    foregroundColor: AppTheme.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Egzersize Başla',
                    style: styles.heading6Bold.copyWith(
                      color: AppTheme.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

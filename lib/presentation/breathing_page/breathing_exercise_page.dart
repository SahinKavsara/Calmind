import 'dart:async';
import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';

/// BreathingExercisePage
/// ---------------------------------------------------------------------------
/// Aktif nefes egzersizi ekranı.
/// - Animasyonlu burun ikonu ve geri sayım.
/// - Pause, Reset, Done butonları.
/// - Apple HIG esintili temiz tasarım.
class BreathingExercisePage extends StatefulWidget {
  final String technique;
  final String sessionLength;

  const BreathingExercisePage({
    super.key,
    required this.technique,
    required this.sessionLength,
  });

  @override
  State<BreathingExercisePage> createState() => _BreathingExercisePageState();
}

class _BreathingExercisePageState extends State<BreathingExercisePage>
    with TickerProviderStateMixin {
  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isPaused = false;
  bool _isCompleted = false;

  late AnimationController _breathingController;
  late AnimationController _pulseController;
  late Animation<double> _breathingAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
    _setupAnimations();
  }

  void _initializeTimer() {
    // Session length'i saniyeye çevir
    final length = widget.sessionLength.toLowerCase();
    if (length.contains('2')) {
      _remainingSeconds = 2 * 60;
    } else if (length.contains('5')) {
      _remainingSeconds = 5 * 60;
    } else if (length.contains('10')) {
      _remainingSeconds = 10 * 60;
    } else if (length.contains('15')) {
      _remainingSeconds = 15 * 60;
    } else if (length.contains('20')) {
      _remainingSeconds = 20 * 60;
    } else {
      _remainingSeconds = 5 * 60; // Default 5 minutes
    }
  }

  void _setupAnimations() {
    _breathingController = AnimationController(
      duration: const Duration(seconds: 4), // 4 saniye nefes alma
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _breathingAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _breathingController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _startBreathingCycle();
  }

  void _startBreathingCycle() {
    if (!_isPaused && !_isCompleted) {
      _breathingController.repeat(reverse: true);
      _pulseController.repeat(reverse: true);
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused && !_isCompleted) {
        setState(() {
          if (_remainingSeconds > 0) {
            _remainingSeconds--;
          } else {
            _isCompleted = true;
            _timer?.cancel();
            _breathingController.stop();
            _pulseController.stop();
            // ignore: avoid_print
            print('[BreathingExercisePage._startTimer] exercise_completed');
          }
        });
      }
    });
  }

  void _pauseExercise() {
    setState(() {
      _isPaused = !_isPaused;
    });

    if (_isPaused) {
      _timer?.cancel();
      _breathingController.stop();
      _pulseController.stop();
      // ignore: avoid_print
      print('[BreathingExercisePage._pauseExercise] exercise_paused');
    } else {
      _startTimer();
      _startBreathingCycle();
      // ignore: avoid_print
      print('[BreathingExercisePage._pauseExercise] exercise_resumed');
    }
  }

  void _resetExercise() {
    setState(() {
      _isPaused = false;
      _isCompleted = false;
      _initializeTimer();
    });

    _timer?.cancel();
    _breathingController.reset();
    _pulseController.reset();
    _startTimer();
    _startBreathingCycle();
    // ignore: avoid_print
    print('[BreathingExercisePage._resetExercise] exercise_reset');
  }

  void _completeExercise() {
    setState(() {
      _isCompleted = true;
    });

    _timer?.cancel();
    _breathingController.stop();
    _pulseController.stop();
    // ignore: avoid_print
    print('[BreathingExercisePage._completeExercise] exercise_done');

    // Navigate back or show completion dialog
    Navigator.of(context).pop();
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _breathingController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);

    // Debug print (kural gereği fonksiyon adını ekleyelim)
    // ignore: avoid_print
    print('[BreathingExercisePage.build]');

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
              print('[BreathingExercisePage.build] menu_tap');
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
              // Breathing visualizer
              Expanded(
                flex: 2,
                child: Center(
                  // Responsive + animated illustration using LayoutBuilder
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final double maxSide = constraints.maxWidth;
                      final double base = maxSide.clamp(220.0, 360.0) * 0.90;
                      final double ring1 =
                          base * (1.0 + 0.05 * _pulseAnimation.value);
                      final double ring2 = base * 0.85;
                      final double ring3 = base * 0.68;
                      final double noseSize = base * 0.30;
                      final double stroke = (base / 200) * 2.2;

                      return AnimatedBuilder(
                        animation: Listenable.merge([
                          _breathingAnimation,
                          _pulseAnimation,
                        ]),
                        builder: (context, child) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer pulse ring halo
                              Container(
                                width: ring1,
                                height: ring1,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppTheme.indigo.withOpacity(
                                      0.10 * (1 - _pulseAnimation.value)),
                                ),
                              ),
                              // Outer circle
                              Transform.scale(
                                scale: _breathingAnimation.value,
                                child: Container(
                                  width: base,
                                  height: base,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppTheme.indigo.withOpacity(0.35),
                                      width: stroke,
                                    ),
                                  ),
                                ),
                              ),
                              // Middle circle
                              Transform.scale(
                                scale: _breathingAnimation.value,
                                child: Container(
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
                              ),
                              // Inner circle
                              Transform.scale(
                                scale: _breathingAnimation.value,
                                child: Container(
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
                              ),
                              // Nose icon (asset)
                              Transform.scale(
                                scale: _breathingAnimation.value,
                                child: Image.asset(
                                  'assets/icons/nose_icon.png',
                                  width: noseSize,
                                  height: noseSize,
                                  color: AppTheme.indigo,
                                ),
                              ),
                              // Breathing arrows
                              Positioned(
                                bottom: base * 0.08,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(width: base * 0.02),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Timer
              Text(
                _formatTime(_remainingSeconds),
                style: styles.heading2Bold.copyWith(
                  color: AppTheme.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              // Control buttons
              Row(
                children: [
                  // Pause/Resume button
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isCompleted ? null : _pauseExercise,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.indigo,
                          foregroundColor: AppTheme.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isPaused ? Icons.play_arrow : Icons.pause,
                              color: AppTheme.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _isPaused ? 'Devam Et' : 'Duraklat',
                              style: styles.bodyBold.copyWith(
                                color: AppTheme.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Reset button
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: OutlinedButton(
                        onPressed: _resetExercise,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.indigo,
                          side: const BorderSide(color: AppTheme.indigo),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Sıfırla',
                          style: styles.bodyBold.copyWith(
                            color: AppTheme.indigo,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Done button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: _completeExercise,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.black.withOpacity(0.6),
                    side: BorderSide(color: AppTheme.black.withOpacity(0.3)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Tamamla',
                    style: styles.bodyBold.copyWith(
                      color: AppTheme.black.withOpacity(0.6),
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

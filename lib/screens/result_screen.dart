import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/categories.dart';
import '../state/profile.dart';
import '../theme/colors.dart';
import '../theme/motifs.dart';

const String kPlayStoreUrl = 'https://play.google.com/store/apps/details?id=com.knowethiopia.app';

class ResultScreen extends ConsumerWidget {
  final Category category;
  final int level;
  final int score;
  final int total;
  const ResultScreen({
    super.key,
    required this.category,
    required this.level,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAm = ref.watch(profileProvider).locale.languageCode == 'am';
    final pct = total == 0 ? 0 : (score / total * 100).round();
    final passed = score >= 7;

    String headline;
    if (score == total) {
      headline = isAm ? 'ፍጹም!' : 'Perfect!';
    } else if (passed) {
      headline = isAm ? 'ጥሩ ነው' : 'Well done';
    } else {
      headline = isAm ? 'እንደገና ሞክር' : 'Try again';
    }

    final accent = category.accent;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              passed ? accent.withOpacity(0.08) : AppColors.mist,
              AppColors.mistDeep,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex: 1),
                TorGaashaIcon(
                  size: 60,
                  color: passed ? accent.withOpacity(0.8) : AppColors.stone.withOpacity(0.3),
                )
                    .animate()
                    .scale(duration: 600.ms, curve: Curves.bounceOut)
                    .shimmer(delay: 800.ms, color: passed ? accent.withOpacity(0.3) : null),
                const SizedBox(height: 24),
                Text(headline,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 40,
                      color: passed ? Colors.white : AppColors.stone,
                    )),
                const SizedBox(height: 8),
                Text(
                    '${isAm ? category.labelAm : category.labelEn} · ${isAm ? "ደረጃ" : "Level"} $level',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.stoneSoft,
                        )),
                const Spacer(flex: 2),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: passed 
                          ? [accent.withOpacity(0.9), accent] 
                          : [const Color(0xFF2D3748), const Color(0xFF1A202C)],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: passed ? accent.withOpacity(0.5) : Colors.white.withOpacity(0.08),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: passed ? accent.withOpacity(0.3) : Colors.black.withOpacity(0.2),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        isAm ? "የተመዘገበ ውጤት" : "YOUR SCORE",
                        style: TextStyle(
                          color: passed 
                              ? Colors.white.withOpacity(0.6) 
                              : Colors.white.withOpacity(0.4),
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('$score / $total',
                          style: const TextStyle(
                            fontSize: 64,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.0,
                            letterSpacing: -2,
                          )).animate().fadeIn(delay: 300.ms).scale(begin: const Offset(0.8, 0.8)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(passed ? 0.15 : 0.08),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('$pct%',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.85),
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 1,
                        color: Colors.white.withOpacity(0.1),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            passed ? Icons.lock_open_rounded : Icons.lock_rounded,
                            size: 16,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                                passed
                                    ? (isAm
                                        ? 'ቀጣዩ ደረጃ ተከፍቷል'
                                        : 'Next level unlocked')
                                    : (isAm
                                        ? '7/10 ለቀጣይ ደረጃ ያስፈልጋል'
                                        : 'Need 7/10 to unlock next level'),
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white.withOpacity(0.6),
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().slideY(begin: 0.2, end: 0, duration: 500.ms),
                const Spacer(flex: 3),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.ios_share_rounded, size: 20),
                    label: Text(isAm ? 'ውጤቱን አጋራ' : 'Share Result'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: accent.withOpacity(0.15),
                      foregroundColor: accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: accent.withOpacity(0.3)),
                      ),
                    ),
                    onPressed: () => _share(context, isAm),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                    child: Text(
                      isAm ? 'ወደ መነሻ ተመለስ' : 'Return to Home',
                      style: const TextStyle(
                        color: AppColors.stoneSoft,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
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

  void _share(BuildContext context, bool isAm) {
    final cat = isAm ? category.labelAm : category.labelEn;
    String message;
    
    if (score == total) {
      message = isAm 
        ? "በ'እወቅ ኢትዮጵያ' ($cat ደረጃ $level) ፍጹም $score/$total አስመዝግቤያለሁ! 🇪🇹\n\nመተግበሪያውን እዚህ ያውርዱ፦ $kPlayStoreUrl"
        : "I got a perfect $score/$total on $cat Level $level in 'Know Ethiopia'! 🇪🇹\n\nDownload the app: $kPlayStoreUrl";
    } else {
      message = isAm
        ? "በ'እወቅ ኢትዮጵያ' ($cat ደረጃ $level) $score/$total አስመዝግቤያለሁ። 🇪🇹\n\nእርስዎም ይሞክሩት፦ $kPlayStoreUrl"
        : "I scored $score/$total on $cat Level $level in 'Know Ethiopia'! 🇪🇹\n\nTry it yourself: $kPlayStoreUrl";
    }
    
    Share.share(message);
  }
}

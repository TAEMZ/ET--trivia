import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/categories.dart';
import '../state/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import 'quiz_screen.dart';

class CategoryScreen extends ConsumerWidget {
  final Category category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final isAm = profile.locale.languageCode == 'am';
    final accent = category.accent;
    return Scaffold(
      appBar: AppBar(
        title: Text(isAm ? category.labelAm : category.labelEn),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.mist, AppColors.mistDeep],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          accent.withOpacity(0.08),
                          AppColors.mistDeep,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: accent.withOpacity(0.15)),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withOpacity(0.06),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'cat_icon_${category.id}',
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [accent.withOpacity(0.25), accent.withOpacity(0.1)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: accent.withOpacity(0.3)),
                              boxShadow: [ 
                                BoxShadow(
                                  color: accent.withOpacity(0.15),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(category.icon,
                                color: accent, size: 28),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isAm ? category.labelEn : category.labelAm,
                                style: isAm
                                    ? TextStyle(
                                        fontSize: 14,
                                        color: accent.withOpacity(0.7),
                                        fontWeight: FontWeight.w600)
                                    : AppTheme.amharic(
                                        size: 14, color: accent.withOpacity(0.7)),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  isAm 
                                    ? '7/10 ቀጣዩን ለመክፈት' 
                                    : 'Score 7/10 to advance',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn().slideX(begin: -0.05, end: 0),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.45,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => _LevelTile(
                      category: category,
                      level: i + 1,
                      isAm: isAm,
                    ).animate().fadeIn(delay: (50 * i).ms).scale(
                          begin: const Offset(0.92, 0.92),
                          curve: Curves.easeOutBack,
                        ),
                    childCount: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelTile extends ConsumerWidget {
  final Category category;
  final int level;
  final bool isAm;
  const _LevelTile(
      {required this.category, required this.level, required this.isAm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final unlocked = profile.isLevelUnlocked(category.id, level);
    final best = profile.bestScore(category.id, level);
    final active = profile.activeQuiz;
    final isResumable = active != null && active.categoryId == category.id && active.level == level;
    final accent = category.accent;

    return Container(
      decoration: BoxDecoration(
        color: unlocked ? AppColors.mistDeep : AppColors.mistDeep.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isResumable ? accent : (unlocked ? accent.withOpacity(0.2) : Colors.white.withOpacity(0.05)),
          width: isResumable ? 2.0 : 1.0,
        ),
        boxShadow: (unlocked || isResumable)
            ? [
                BoxShadow(
                  color: isResumable ? AppColors.stone.withOpacity(0.15) : accent.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: unlocked
              ? () => Navigator.of(context).push(PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => QuizScreen(category: category, level: level),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.97, end: 1.0).animate(
                            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
                          ),
                          child: child,
                        ),
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 300),
                  ))
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isResumable ? accent.withOpacity(0.2) : (unlocked ? accent.withOpacity(0.12) : Colors.white.withOpacity(0.04)),
                    shape: BoxShape.circle,
                  ),
                  child: Text('$level',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isResumable ? Colors.white : (unlocked ? accent : AppColors.slateMute),
                      )),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Level $level',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      if (isResumable)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            isAm ? 'ቀጥል' : 'RESUME',
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: AppColors.mistDeep,
                            ),
                          ),
                        )
                      else if (!unlocked)
                        const Icon(Icons.lock_rounded, size: 12, color: AppColors.mute)
                      else if (best >= 7)
                        Row(
                          children: [
                            const Icon(Icons.stars_rounded, size: 14, color: AppColors.silver),
                            const SizedBox(width: 4),
                            Text(
                              '$best/10',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.silver,
                              ),
                            ),
                          ],
                        )
                      else
                        Text(
                          best > 0 ? '$best/10' : 'Start',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: best > 0 ? AppColors.stoneSoft : accent,
                          ),
                        ),
                    ],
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


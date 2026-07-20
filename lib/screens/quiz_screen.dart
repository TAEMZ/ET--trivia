import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/categories.dart';
import '../data/models.dart';
import '../data/question_repo.dart';
import '../state/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import '../theme/motifs.dart';
import 'result_screen.dart';

final _repoProvider = Provider<QuestionRepo>((ref) => QuestionRepo());

class QuizScreen extends ConsumerStatefulWidget {
  final Category category;
  final int level;
  const QuizScreen({super.key, required this.category, required this.level});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  List<Question> _questions = [];
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _loading = true;
  String? _error;
  bool _showVictory = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(_repoProvider);
      final qs =
          await repo.levelQuestions(widget.category.fileName, widget.level);
      if (!mounted) return;
      
      final profile = ref.read(profileProvider);
      final active = profile.activeQuiz;
      
      int startIndex = 0;
      int startScore = 0;
      int? startSelected;
      
      if (active != null && 
          active.categoryId == widget.category.id && 
          active.level == widget.level) {
        startIndex = active.index;
        startScore = active.score;
        startSelected = active.selected;
      }

      setState(() {
        _questions = qs;
        _index = startIndex < qs.length ? startIndex : 0;
        _score = startScore;
        _selected = startSelected;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  void _select(int i) {
    if (_selected != null) return;
    setState(() {
      _selected = i;
      if (i == _questions[_index].correctIndex) _score++;
    });
    
    ref.read(profileProvider.notifier).saveActiveQuiz(ActiveQuiz(
      categoryId: widget.category.id,
      level: widget.level,
      index: _index,
      score: _score,
      selected: _selected,
    ));
  }

  void _next() {
    if (_index >= _questions.length - 1) {
      _finish();
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
      ref.read(profileProvider.notifier).saveActiveQuiz(ActiveQuiz(
        categoryId: widget.category.id,
        level: widget.level,
        index: _index,
        score: _score,
        selected: null,
      ));
    }
  }

  void _finish() {
    setState(() => _showVictory = true);
    
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      ref
          .read(profileProvider.notifier)
          .recordResult(widget.category.id, widget.level, _score);
      
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => ResultScreen(
          category: widget.category, // Fixed: passing Category object
          level: widget.level,
          score: _score,
          total: _questions.length,
        ),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAm = ref.watch(profileProvider).locale.languageCode == 'am';
    
    if (_showVictory) {
      return Scaffold(
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.stone, AppColors.stone.withOpacity(0.9)],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const TorGaashaIcon(size: 100, color: Colors.white70)
                  .animate()
                  .scale(duration: 800.ms, curve: Curves.elasticOut)
                  .shimmer(delay: 800.ms, duration: 1500.ms)
                  .then()
                  .shake(duration: 500.ms),
              const SizedBox(height: 40),
              Text(
                isAm ? "እንኳን ደስ አላችሁ!" : "CONGRATULATIONS!",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.5, end: 0),
              const SizedBox(height: 12),
              Text(
                isAm ? "ደረጃ ${widget.level} ተጠናቋል" : "Level ${widget.level} Completed",
                style: const TextStyle(
                  color: AppColors.mist,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ).animate().fadeIn(delay: 600.ms),
            ],
          ),
        ),
      );
    }

    if (_loading) {
      return const Scaffold(
          body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: AppColors.coral),
                const SizedBox(height: 16),
                Text('Failed to load questions:\n$_error',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Text(
                'No questions available for this level yet.',
                textAlign: TextAlign.center),
          ),
        ),
      );
    }

    final q = _questions[_index];
    final qText = isAm ? q.questionAm : q.questionEn;
    final qSecondary = isAm ? q.questionEn : q.questionAm;
    final options = isAm ? q.optionsAm : q.optionsEn;
    final correct = q.correctIndex;
    final answered = _selected != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            '${isAm ? widget.category.labelAm : widget.category.labelEn} · L${widget.level}'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: widget.category.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${isAm ? "ጥያቄ" : "Q"} ${_index + 1}/${_questions.length}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: widget.category.accent,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.stars_rounded, size: 14, color: widget.category.accent),
                              const SizedBox(width: 4),
                              Text(
                                '$_score',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Stack(
                      children: [
                        Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: ((_index + 1) / _questions.length).clamp(0.0, 1.0),
                          child: Container(
                            height: 6,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [widget.category.accent, widget.category.accent.withOpacity(0.7)],
                              ),
                              borderRadius: BorderRadius.circular(3),
                              boxShadow: [
                                BoxShadow(
                                  color: widget.category.accent.withOpacity(0.4),
                                  blurRadius: 6,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              widget.category.accent.withOpacity(0.06),
                              AppColors.mistDeep,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: widget.category.accent.withOpacity(0.12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.category.accent.withOpacity(0.06),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(qText,
                                style: isAm
                                    ? AppTheme.amharic(
                                        size: 24,
                                        weight: FontWeight.bold,
                                        color: AppColors.stone)
                                    : Theme.of(context).textTheme.displaySmall?.copyWith(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        )),
                            const SizedBox(height: 12),
                            Text(qSecondary,
                                style: isAm
                                    ? const TextStyle(
                                        fontSize: 15,
                                        color: AppColors.mute,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500)
                                    : AppTheme.amharic(
                                        size: 16, color: AppColors.mute)),
                          ],
                        ),
                      ).animate().fadeIn().slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 24),
                      ...List.generate(options.length, (i) {
                        Color border = AppColors.mute.withOpacity(0.2);
                        Color bg = Colors.transparent;
                        Color text = AppColors.stone;
                        IconData? trailing;
                        Color trailingColor = AppColors.mute;
                        
                        if (answered) {
                          if (i == correct) {
                            border = AppColors.emerald;
                            bg = AppColors.emerald.withOpacity(0.12);
                            trailing = Icons.check_circle_rounded;
                            trailingColor = AppColors.emerald;
                          } else if (i == _selected) {
                            border = AppColors.coral;
                            bg = AppColors.coral.withOpacity(0.10);
                            trailing = Icons.cancel_rounded;
                            trailingColor = AppColors.coral;
                          }
                        }
                        
                        Widget optionWidget = Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: answered ? null : () => _select(i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: border, width: 2),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(options[i],
                                          style: isAm
                                              ? AppTheme.amharic(
                                                  size: 17,
                                                  weight: FontWeight.w600,
                                                  color: text)
                                              : TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.w600,
                                                  color: text,
                                                  height: 1.3)),
                                    ),
                                    if (trailing != null)
                                      Icon(trailing,
                                          color: trailingColor, size: 24),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );

                        // Entrance animation
                        optionWidget = optionWidget
                            .animate()
                            .fadeIn(delay: (100 * i).ms)
                            .slideX(begin: 0.1, end: 0);

                        // Interactive answer feedback animations
                        if (answered) {
                          if (i == correct && i == _selected) {
                            // Elastic bounce for correct selection
                            optionWidget = optionWidget.animate().scale(
                                  begin: const Offset(1.0, 1.0),
                                  end: const Offset(1.03, 1.03),
                                  duration: 400.ms,
                                  curve: Curves.elasticOut,
                                );
                          } else if (i == _selected) {
                            // Shake for incorrect selection
                            optionWidget = optionWidget.animate().shake(
                                  hz: 8,
                                  offset: const Offset(6, 0),
                                  duration: 400.ms,
                                );
                          }
                        }

                        return optionWidget;
                      }),
                      if (answered) ...[
                        const SizedBox(height: 16),
                        _ExplanationCard(question: q, isAm: isAm)
                            .animate()
                            .fadeIn(),
                      ],
                    ],
                  ),
                ),
              ),
              if (answered)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: widget.category.accent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _next,
                      child: Text(
                        _index >= _questions.length - 1
                            ? (isAm ? 'ጨርስ' : 'Finish')
                            : (isAm ? 'ቀጣይ' : 'Next'),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ).animate().fadeIn().scale(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExplanationCard extends StatelessWidget {
  final Question question;
  final bool isAm;
  const _ExplanationCard({required this.question, required this.isAm});

  @override
  Widget build(BuildContext context) {
    final text = isAm ? question.explanationAm : question.explanationEn;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.indigo.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: AppColors.indigo.withOpacity(0.18), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline_rounded,
                  size: 20, color: AppColors.indigo),
              const SizedBox(width: 8),
              Text(isAm ? 'ማብራሪያ' : 'EXPLANATION',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.indigo,
                      letterSpacing: 1.0)),
            ],
          ),
          const SizedBox(height: 12),
          Text(text,
              style: isAm
                  ? AppTheme.amharic(size: 15, color: AppColors.stone)
                  : Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 15,
                        height: 1.5,
                      )),
          if (question.sourceCitation.isNotEmpty) ...[
            const SizedBox(height: 12),
            TiletDivider(color: AppColors.indigo.withOpacity(0.1), height: 10),
            const SizedBox(height: 8),
            Text(question.sourceCitation,
                style: const TextStyle(
                    fontSize: 11,
                    fontStyle: FontStyle.italic,
                    color: AppColors.mute)),
          ],
          if (question.sourceUrl != null && question.sourceUrl!.isNotEmpty) ...[
            const SizedBox(height: 4),
            SelectableText(question.sourceUrl!,
                style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.indigo,
                    decoration: TextDecoration.underline)),
          ],
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

@immutable
class ActiveQuiz {
  final String categoryId;
  final int level;
  final int index;
  final int score;
  final int? selected;

  const ActiveQuiz({
    required this.categoryId,
    required this.level,
    required this.index,
    required this.score,
    this.selected,
  });

  Map<String, dynamic> toJson() => {
        'cat': categoryId,
        'lvl': level,
        'idx': index,
        'scr': score,
        'sel': selected,
      };

  factory ActiveQuiz.fromJson(Map<String, dynamic> j) => ActiveQuiz(
        categoryId: j['cat'],
        level: j['lvl'],
        index: j['idx'],
        score: j['scr'],
        selected: j['sel'],
      );
}

@immutable
class Profile {
  final String name;
  final Locale locale;
  final Map<String, Map<int, int>> bestByCategoryLevel;
  final ActiveQuiz? activeQuiz;

  const Profile({
    required this.name,
    required this.locale,
    required this.bestByCategoryLevel,
    this.activeQuiz,
  });

  static const empty = Profile(
    name: '',
    locale: Locale('en'),
    bestByCategoryLevel: {},
  );

  Profile copyWith({
    String? name,
    Locale? locale,
    Map<String, Map<int, int>>? best,
    ActiveQuiz? active,
    bool clearActive = false,
  }) =>
      Profile(
        name: name ?? this.name,
        locale: locale ?? this.locale,
        bestByCategoryLevel: best ?? bestByCategoryLevel,
        activeQuiz: clearActive ? null : (active ?? activeQuiz),
      );

  int bestScore(String cat, int level) =>
      bestByCategoryLevel[cat]?[level] ?? 0;

  int totalScore() {
    var s = 0;
    for (final m in bestByCategoryLevel.values) {
      for (final v in m.values) {
        s += v;
      }
    }
    return s;
  }

  bool isLevelUnlocked(String cat, int level) {
    if (level == 1) return true;
    return bestScore(cat, level - 1) >= 7;
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'locale': locale.languageCode,
        'best': bestByCategoryLevel.map(
            (k, v) => MapEntry(k, v.map((kk, vv) => MapEntry(kk.toString(), vv)))),
        'active': activeQuiz?.toJson(),
      };

  factory Profile.fromJson(Map<String, dynamic> j) {
    final bestRaw = j['best'] as Map<String, dynamic>? ?? {};
    final best = <String, Map<int, int>>{};
    for (final e in bestRaw.entries) {
      final inner = (e.value as Map).map(
        (k, v) => MapEntry(int.parse(k.toString()), (v as num).toInt()),
      );
      best[e.key] = inner;
    }
    final activeRaw = j['active'] as Map<String, dynamic>?;
    return Profile(
      name: j['name'] as String? ?? '',
      locale: Locale((j['locale'] as String?) ?? 'en'),
      bestByCategoryLevel: best,
      activeQuiz: activeRaw != null ? ActiveQuiz.fromJson(activeRaw) : null,
    );
  }
}

class ProfileNotifier extends StateNotifier<Profile> {
  ProfileNotifier() : super(Profile.empty) {
    _load();
  }

  static const _key = 'profile_v2';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      try {
        state = Profile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {}
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(state.toJson()));
  }

  Future<void> setName(String name) async {
    state = state.copyWith(name: name);
    await _save();
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    await _save();
  }

  Future<void> saveActiveQuiz(ActiveQuiz quiz) async {
    state = state.copyWith(active: quiz);
    await _save();
  }

  Future<void> clearActiveQuiz() async {
    state = state.copyWith(clearActive: true);
    await _save();
  }

  Future<void> recordResult(String category, int level, int score) async {
    final updated = Map<String, Map<int, int>>.from(state.bestByCategoryLevel);
    final inner = Map<int, int>.from(updated[category] ?? {});
    if (score > (inner[level] ?? 0)) {
      inner[level] = score;
      updated[category] = inner;
      state = state.copyWith(best: updated, clearActive: true);
      await _save();
    } else {
      state = state.copyWith(clearActive: true);
      await _save();
    }
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, Profile>(
    (ref) => ProfileNotifier());

import 'package:flutter/material.dart';
import '../theme/colors.dart';

class Category {
  final String id;
  final String fileName;
  final String labelEn;
  final String labelAm;
  final IconData icon;
  final Color accent;

  const Category({
    required this.id,
    required this.fileName,
    required this.labelEn,
    required this.labelAm,
    required this.icon,
    required this.accent,
  });
}

const kCategories = <Category>[
  Category(
    id: 'history',
    fileName: 'history.json',
    labelEn: 'History',
    labelAm: 'ታሪክ',
    icon: Icons.account_balance_outlined,
    accent: AppColors.amber,
  ),
  Category(
    id: 'music',
    fileName: 'music.json',
    labelEn: 'Music',
    labelAm: 'ሙዚቃ',
    icon: Icons.music_note_outlined,
    accent: AppColors.indigo,
  ),
  Category(
    id: 'film_theatre',
    fileName: 'film_theatre.json',
    labelEn: 'Film & Theatre',
    labelAm: 'ፊልምና ቴአትር',
    icon: Icons.theater_comedy_outlined,
    accent: AppColors.coral,
  ),
  Category(
    id: 'sports',
    fileName: 'sports.json',
    labelEn: 'Sports',
    labelAm: 'ስፖርት',
    icon: Icons.directions_run_outlined,
    accent: AppColors.emerald,
  ),
  Category(
    id: 'geography',
    fileName: 'geography.json',
    labelEn: 'Geography',
    labelAm: 'ጂኦግራፊ',
    icon: Icons.terrain_outlined,
    accent: AppColors.indigoDeep,
  ),
  Category(
    id: 'food_coffee',
    fileName: 'food_coffee.json',
    labelEn: 'Food & Coffee',
    labelAm: 'ምግብና ቡና',
    icon: Icons.coffee_outlined,
    accent: AppColors.goldDeep,
  ),
  Category(
    id: 'language_script',
    fileName: 'language_script.json',
    labelEn: 'Language & Script',
    labelAm: 'ቋንቋና ፊደል',
    icon: Icons.menu_book_outlined,
    accent: AppColors.teal,
  ),
  Category(
    id: 'architecture_landmarks',
    fileName: 'architecture_landmarks.json',
    labelEn: 'Architecture & Landmarks',
    labelAm: 'ሕንፃና ቅርስ',
    icon: Icons.location_city_outlined,
    accent: AppColors.gold,
  ),
  Category(
    id: 'traditions_customs',
    fileName: 'traditions_customs.json',
    labelEn: 'Traditions & Customs',
    labelAm: 'ባህልና ሥርዓት',
    icon: Icons.local_florist_outlined,
    accent: AppColors.rose,
  ),
  Category(
    id: 'general',
    fileName: 'general.json',
    labelEn: 'General',
    labelAm: 'ጠቅላላ',
    icon: Icons.public_outlined,
    accent: AppColors.indigo,
  ),
];

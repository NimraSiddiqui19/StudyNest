import 'package:flutter/material.dart';

/// All icons and asset paths used in StudyNest.
class AppAssets {
  AppAssets._();

  // Icons
  static const IconData home = Icons.home_outlined;
  static const IconData profile = Icons.person_outline;
  static const IconData add = Icons.add;
  static const IconData close = Icons.close;
  static const IconData calendar = Icons.calendar_today_outlined;
  static const IconData time = Icons.access_time;
  static const IconData emptyState = Icons.mode_comment_outlined;
  static const IconData logo = Icons.chat_bubble_outline;
  static const IconData visibility = Icons.visibility_outlined;
  static const IconData visibilityOff = Icons.visibility_off_outlined;
  static const IconData logout = Icons.logout;

  // Asset paths (placeholder for the Lottie animation in the empty state design)
  static const String emptyStateLottie = 'assets/lottie/empty_state.json';
}
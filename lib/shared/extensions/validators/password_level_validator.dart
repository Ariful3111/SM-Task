import 'dart:ui';

import 'package:sm_task/core/constants/app_colors.dart';

enum PasswordLevel { weak, medium, strong }

PasswordLevel checkPasswordLevel(String value) {
  if (value.length < 8) {
    return PasswordLevel.weak;
  }

  final hasLetters = value.contains(RegExp(r'[a-zA-Z]'));
  final hasNumbers = value.contains(RegExp(r'[0-9]'));

  if (hasLetters && hasNumbers) {
    return PasswordLevel.strong;
  }

  return PasswordLevel.weak;
}

String levelText(PasswordLevel level) {
  switch (level) {
    case PasswordLevel.weak:
      return 'Weak';
    case PasswordLevel.medium:
      return 'Medium';
    case PasswordLevel.strong:
      return 'Strong';
  }
}

Color levelColor(PasswordLevel strength) {
    switch (strength) {
      case PasswordLevel.weak:
        return AppColors.primaryColor;
      case PasswordLevel.medium:
        return AppColors.primaryColor;
      case PasswordLevel.strong:
        return AppColors.primaryColor;
    }
  }

  int activeBars(PasswordLevel strength) {
    switch (strength) {
      case PasswordLevel.weak:
        return 1;
      case PasswordLevel.medium:
        return 2;
      case PasswordLevel.strong:
        return 3;
    }
  }

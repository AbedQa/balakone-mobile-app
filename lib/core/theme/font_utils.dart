import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FontUtils {
  // Font families - Using system fonts as fallbacks
  static const String tajawalFont = 'Tajawal'; // For English (when available)
  static const String ciroFont = 'Cairo'; // For Arabic (when available)
  static const String fallbackFont = 'Roboto'; // Fallback font
  static const String systemFont = 'System'; // System font fallback

  /// Get the appropriate font family based on the current locale
  static String getFontFamily(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AppLocalizations.of(context);

    // Check if we have localization and if it's Arabic
    if (l10n != null) {
      // Check if the current locale is Arabic
      if (locale.languageCode == 'ar') {
        // For now, use system font until Ciro is available
        return systemFont;
      }
    }

    // Default to system font for English and other languages until Tajawal is available
    return systemFont;
  }

  /// Get font family for a specific locale
  static String getFontFamilyForLocale(Locale locale) {
    if (locale.languageCode == 'ar') {
      return systemFont; // Use system font until Ciro is available
    }
    return systemFont; // Use system font until Tajawal is available
  }

  /// Check if current locale is Arabic
  static bool isArabic(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode == 'ar';
  }

  /// Check if current locale is English
  static bool isEnglish(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode == 'en';
  }
}

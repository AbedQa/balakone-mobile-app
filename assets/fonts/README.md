# Custom Fonts

This directory is for custom fonts for the ecommerce app. Currently, the app uses system fonts as fallbacks.

## Fonts Required (Optional):

### Tajawal (English)
- Tajawal-Regular.ttf
- Tajawal-Medium.ttf (weight: 500)
- Tajawal-Bold.ttf (weight: 700)

### Cairo (Arabic)
- Cairo-Regular.ttf
- Cairo-Medium.ttf (weight: 500)
- Cairo-Bold.ttf (weight: 700)

## How to Add Fonts:

1. **Download the font files from:**
   - Tajawal: https://fonts.google.com/specimen/Tajawal
   - Cairo: https://fonts.google.com/specimen/Cairo

2. **Place the font files** in this directory with the exact names listed above

3. **Uncomment the fonts section** in `pubspec.yaml`:
   ```yaml
   fonts:
     - family: Tajawal
       fonts:
         - asset: assets/fonts/Tajawal-Regular.ttf
         - asset: assets/fonts/Tajawal-Medium.ttf
           weight: 500
         - asset: assets/fonts/Tajawal-Bold.ttf
           weight: 700
     - family: Cairo
       fonts:
         - asset: assets/fonts/Cairo-Regular.ttf
         - asset: assets/fonts/Cairo-Medium.ttf
           weight: 500
         - asset: assets/fonts/Cairo-Bold.ttf
           weight: 700
   ```

4. **Update FontUtils** to use the custom fonts:
   ```dart
   // In lib/core/theme/font_utils.dart
   static String getFontFamily(BuildContext context) {
     final locale = Localizations.localeOf(context);
     if (locale.languageCode == 'ar') {
       return 'Cairo'; // Use Cairo for Arabic
     }
     return 'Tajawal'; // Use Tajawal for English
   }
   ```

5. **Run `flutter pub get`** to update the app

## Current Status:
✅ **App is working** with system fonts as fallbacks
✅ **Font system is ready** - just add the font files when needed
✅ **Language switching works** - fonts will change automatically when custom fonts are added

## Fallback:
If font files are not available, the app uses system fonts (Roboto on Android, San Francisco on iOS) which work perfectly for both Arabic and English text.

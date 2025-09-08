import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final bool automaticallyImplyLeading;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    Key? key,
    this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.automaticallyImplyLeading = true,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: AppTextStyles.titleLarge.copyWith(
                color: foregroundColor ??
                    (isDarkMode
                        ? AppColors.darkTextPrimary
                        : AppColors.textPrimary),
              ),
            )
          : null,
      actions: actions,
      leading: leading ??
          (automaticallyImplyLeading && Navigator.canPop(context)
              ? IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: foregroundColor ??
                        (isDarkMode
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary),
                  ),
                  onPressed: onBackPressed ?? () => Navigator.pop(context),
                )
              : null),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ??
          (isDarkMode ? AppColors.darkSurface : AppColors.white),
      foregroundColor: foregroundColor ??
          (isDarkMode ? AppColors.darkTextPrimary : AppColors.textPrimary),
      elevation: elevation,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

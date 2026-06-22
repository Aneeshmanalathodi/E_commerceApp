import 'package:flutter/material.dart';
import '../../../config/theme/app_theme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onLeadingPressed;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool showLeading;
  final TextEditingController? searchController;
  final VoidCallback? onSearchChanged;
  final bool showSearch;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.onLeadingPressed,
    this.actions,
    this.backgroundColor,
    this.showLeading = true,
    this.searchController,
    this.onSearchChanged,
    this.showSearch = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      backgroundColor:
          backgroundColor ??
          (isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight),
      elevation: 0,
      centerTitle: true,
      leading: showLeading
          ? IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: onLeadingPressed ?? () => Navigator.pop(context),
            )
          : null,
      title: showSearch
          ? Container(
              height: 40,
              decoration: BoxDecoration(
                color: isDarkMode
                    ? AppColors.backgroundDark
                    : AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: searchController,
                onChanged: (_) => onSearchChanged?.call(),
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            )
          : Text(title),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

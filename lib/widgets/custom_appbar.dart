import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final Widget? leading;
  final bool centerTitle;
  final String? subtitle;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 1.0,
    this.leading,
    this.centerTitle = false,
    this.subtitle,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(
      subtitle != null ? kToolbarHeight + 30 : kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      title: subtitle != null
          ? Column(
              crossAxisAlignment: centerTitle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2.0),
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: 12.0,
                    fontWeight: FontWeight.normal,
                    color: foregroundColor?.withOpacity(0.8) ??
                        (isDark ? Colors.grey[300] : Colors.grey[600]),
                  ),
                ),
              ],
            )
          : Text(
              title,
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
      leading: leading ??
          (showBackButton
              ? IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
                )
              : null),
      actions: actions,
      backgroundColor: backgroundColor ??
          (isDark ? Colors.grey[900] : Colors.blue),
      foregroundColor: foregroundColor ??
          (isDark ? Colors.white : Colors.white),
      elevation: elevation,
      centerTitle: centerTitle,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(subtitle != null ? 16.0 : 0.0),
        ),
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: backgroundColor == null
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [Colors.grey[900]!, Colors.grey[800]!]
                      : [Colors.blue, Colors.lightBlue],
                )
              : null,
        ),
      ),
    );
  }
}

// Variante de AppBar avec recherche
class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TextEditingController searchController;
  final void Function(String) onSearchChanged;
  final VoidCallback onSearchClosed;
  final String hintText;
  final bool isSearching;

  const SearchAppBar({
    Key? key,
    required this.searchController,
    required this.onSearchChanged,
    required this.onSearchClosed,
    this.hintText = 'Rechercher...',
    required this.isSearching,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      leading: isSearching
          ? IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: onSearchClosed,
            )
          : null,
      title: isSearching
          ? TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              autofocus: true,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
                border: InputBorder.none,
              ),
            )
          : Text('Mes Notes'),
      actions: [
        if (!isSearching)
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Cette action sera gérée par le parent
              // via le callback onSearchChanged
            },
          ),
        if (isSearching && searchController.text.isNotEmpty)
          IconButton(
            icon: Icon(Icons.clear),
            onPressed: () {
              searchController.clear();
              onSearchChanged('');
            },
          ),
      ],
      backgroundColor: isDark ? Colors.grey[900] : Colors.blue,
      foregroundColor: Colors.white,
    );
  }
}
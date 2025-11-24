import 'package:flutter/material.dart';

/// Кастомный TabBar виджет
class TabBarCustomWidget extends StatelessWidget {
  final List<TabData> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onTabChanged;
  final Color? selectedColor;
  final Color? unselectedColor;
  final TextStyle? selectedTextStyle;
  final TextStyle? unselectedTextStyle;
  final EdgeInsets? padding;
  final bool isScrollable;

  const TabBarCustomWidget({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    this.onTabChanged,
    this.selectedColor,
    this.unselectedColor,
    this.selectedTextStyle,
    this.unselectedTextStyle,
    this.padding,
    this.isScrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = this.selectedColor ?? theme.primaryColor;
    final unselectedColor = this.unselectedColor ?? Colors.grey[600];

    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
      child: isScrollable
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _buildTabs(context, selectedColor, unselectedColor),
              ),
            )
          : Row(
              children: _buildTabs(context, selectedColor, unselectedColor),
            ),
    );
  }

  List<Widget> _buildTabs(
    BuildContext context,
    Color selectedColor,
    Color unselectedColor,
  ) {
    return tabs.asMap().entries.map((entry) {
      final index = entry.key;
      final tab = entry.value;
      final isSelected = index == selectedIndex;

      return Expanded(
        child: GestureDetector(
          onTap: () => onTabChanged?.call(index),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isSelected ? selectedColor : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (tab.icon != null) ...[
                  Icon(
                    tab.icon,
                    size: 20,
                    color: isSelected ? selectedColor : unselectedColor,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  tab.label,
                  style: isSelected
                      ? (selectedTextStyle ??
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: selectedColor,
                                fontWeight: FontWeight.bold,
                              ))
                      : (unselectedTextStyle ??
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: unselectedColor,
                              )),
                ),
                if (tab.badge != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: isSelected ? selectedColor : unselectedColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      tab.badge.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }).toList();
  }
}

class TabData {
  final String label;
  final IconData? icon;
  final int? badge;

  const TabData({
    required this.label,
    this.icon,
    this.badge,
  });
}


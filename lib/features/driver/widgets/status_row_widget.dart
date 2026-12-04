import 'package:flutter/material.dart';

/// موديل يمثل عنصر واحد (أيقونة + نص)
class StatItemData {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final TextStyle? textStyle;

  const StatItemData({
    required this.icon,
    required this.label,
    this.iconColor,
    this.textStyle,
  });
}

/// Widget قابلة لإعادة الاستخدام لعرض مجموعة من البيانات أفقياً
class StatsRowWidget extends StatelessWidget {
  final List<StatItemData> items;
  final MainAxisAlignment mainAxisAlignment;
  final double spacing;
  final double iconSize;
  final Color defaultIconColor;
  final TextStyle? defaultTextStyle;
  final EdgeInsetsGeometry? padding;
  final bool wrapOnOverflow;

  const StatsRowWidget({
    super.key,
    required this.items,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    this.spacing = 6.0,
    this.iconSize = 23.0,
    this.defaultIconColor = const Color(0xFF374151),
    this.defaultTextStyle,
    this.padding,
    this.wrapOnOverflow = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextStyle =
        defaultTextStyle ??
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: const Color(0xFF374151),
          fontWeight: FontWeight.w500,
          fontSize: 15,
        );

    final children = items.map((item) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            item.icon,
            size: iconSize,
            color: item.iconColor ?? defaultIconColor,
          ),
          SizedBox(width: spacing),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.label,
              style: item.textStyle ?? effectiveTextStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }).toList();

    final content = wrapOnOverflow
        ? Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: children,
          )
        : Row(mainAxisAlignment: mainAxisAlignment, children: children);

    if (padding != null) {
      return Padding(padding: padding!, child: content);
    }
    return content;
  }
}

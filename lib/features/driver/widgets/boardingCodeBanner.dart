import 'package:flutter/material.dart';

class BoardingCodeBanner extends StatefulWidget {
  final String title;
  final String code;
  final IconData leadingIcon;
  final Color backgroundColor;
  final Color accentColor;
  final Color textColor;
  final Widget? expandedContent;
  final VoidCallback? onTap;

  const BoardingCodeBanner({
    super.key,
    this.title = 'Boarding Code:',
    required this.code,
    this.leadingIcon = Icons.confirmation_number_outlined,
    this.backgroundColor = const Color(0xFFD6EFEA),
    this.accentColor = const Color(0xFF1A8F86),
    this.textColor = const Color(0xFF374151),
    this.expandedContent,
    this.onTap,
  });

  @override
  State<BoardingCodeBanner> createState() => _BoardingCodeBannerState();
}

class _BoardingCodeBannerState extends State<BoardingCodeBanner> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool hasExpandable = widget.expandedContent != null;

    return Material(
      color: widget.backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          if (hasExpandable) {
            setState(() => _isExpanded = !_isExpanded);
          }
          widget.onTap?.call();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(widget.leadingIcon, color: widget.accentColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${widget.title} ',
                    style: TextStyle(
                      color: widget.textColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    widget.code,
                    style: TextStyle(
                      color: widget.textColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              if (hasExpandable)
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: widget.expandedContent!,
                  ),
                  crossFadeState: _isExpanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 200),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:zajel_run/features/driver/widgets/stopItemModel.dart';

class RouteStopsTimelineWidget extends StatefulWidget {
  final List<StopItemModel> stops;
  final void Function(StopItemModel stop)? onSkipStop;
  final void Function(StopItemModel stop)? onStopTap;
  final String headerTitle;
  final String skipButtonText;
  final bool showHeaderCount;
  final EdgeInsetsGeometry padding;

  const RouteStopsTimelineWidget({
    super.key,
    required this.stops,
    this.onSkipStop,
    this.onStopTap,
    this.headerTitle = '',
    this.skipButtonText = 'Skip Stop',
    this.showHeaderCount = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  });

  @override
  State<RouteStopsTimelineWidget> createState() =>
      _RouteStopsTimelineWidgetState();
}

class _RouteStopsTimelineWidgetState extends State<RouteStopsTimelineWidget> {
  late Set<String> _expandedIds;

  @override
  void initState() {
    super.initState();
    _expandedIds = {
      for (final stop in widget.stops)
        if (stop.isExpandedByDefault) stop.id,
    };
  }

  @override
  void didUpdateWidget(covariant RouteStopsTimelineWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stops != widget.stops) {
      final validIds = widget.stops.map((e) => e.id).toSet();
      _expandedIds.removeWhere((id) => !validIds.contains(id));
      for (final stop in widget.stops) {
        if (stop.isExpandedByDefault) {
          _expandedIds.add(stop.id);
        }
      }
    }
  }

  void _toggleExpand(String id) {
    setState(() {
      if (_expandedIds.contains(id)) {
        _expandedIds.remove(id);
      } else {
        _expandedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final String effectiveHeader = widget.headerTitle.isNotEmpty
        ? widget.headerTitle
        : '${widget.stops.length} Stops';

    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showHeaderCount) ...[
            Text(
              effectiveHeader,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),
          ],
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.stops.length,
            itemBuilder: (context, index) {
              final stop = widget.stops[index];
              final isLast = index == widget.stops.length - 1;
              final isExpanded = _expandedIds.contains(stop.id);

              return _StopTimelineRow(
                stop: stop,
                isLast: isLast,
                isExpanded: isExpanded,
                skipButtonText: widget.skipButtonText,
                onToggleExpand: () {
                  _toggleExpand(stop.id);
                  widget.onStopTap?.call(stop);
                },
                onSkip: () => widget.onSkipStop?.call(stop),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StopTimelineRow extends StatelessWidget {
  final StopItemModel stop;
  final bool isLast;
  final bool isExpanded;
  final String skipButtonText;
  final VoidCallback onToggleExpand;
  final VoidCallback onSkip;

  const _StopTimelineRow({
    required this.stop,
    required this.isLast,
    required this.isExpanded,
    required this.skipButtonText,
    required this.onToggleExpand,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final bool isRose = stop.themeVariant == StopThemeVariant.rose;
    final Color primaryColor = isRose
        ? const Color(0xFFE05A75)
        : const Color(0xFF28A79B);
    final Color badgeBgColor = isRose
        ? const Color(0xFFFDE8EC)
        : const Color(0xFFE0F4F1);

    final String ridersText = stop.ridersCount == 1
        ? '1 Rider'
        : '${stop.ridersCount} Riders';

    final double lineHeight = isExpanded && stop.hasImage ? 195 : 52;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // العمود الأيسر: Pin الرقم + الوقت + الخط المنقط بارتفاع محدد بدون IntrinsicHeight
        SizedBox(
          width: 58,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _NumberPinBadge(number: stop.orderNumber, color: primaryColor),
              const SizedBox(height: 6),
              _TimeChip(timeText: stop.timeLabel),
              if (!isLast) ...[
                const SizedBox(height: 6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  height: lineHeight,
                  width: 8,
                  child: CustomPaint(
                    painter: const _DashedLinePainter(color: Color(0xFFD1D5DB)),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 14),

        // العمود الأيمن: بيانات المحطة + الركاب + زر Skip Stop + الصورة
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 4 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onToggleExpand,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (stop.isNextStop) ...[
                                Text(
                                  'NEXT STOP',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.5,
                                    color: primaryColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                              ],
                              Text(
                                stop.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1F2937),
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: const Color(0xFF28A79B),
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBgColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.groups_rounded,
                            size: 18,
                            color: primaryColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            ridersText,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (stop.hasNoRiders)
                      OutlinedButton.icon(
                        onPressed: onSkip,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFE05A75),
                          side: const BorderSide(
                            color: Color(0xFFE05A75),
                            width: 1.3,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                        ),
                        icon: Text(
                          skipButtonText,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        label: const Icon(Icons.skip_next_rounded, size: 18),
                      ),
                  ],
                ),

                if (stop.hasImage)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: _buildStopImage(stop),
                            )
                          : const SizedBox(width: double.infinity, height: 0),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStopImage(StopItemModel stop) {
    if (stop.assetImagePath != null && stop.assetImagePath!.isNotEmpty) {
      return Image.asset(
        stop.assetImagePath!,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }

    return Image.network(
      stop.imageUrl!,
      height: 150,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: 150,
        width: double.infinity,
        color: const Color(0xFFF3F4F6),
        alignment: Alignment.center,
        child: const Icon(
          Icons.image_not_supported_outlined,
          color: Color(0xFF9CA3AF),
        ),
      ),
    );
  }
}

class _NumberPinBadge extends StatelessWidget {
  final int number;
  final Color color;

  const _NumberPinBadge({required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.location_on, size: 42, color: color),
          Positioned(
            top: 7,
            child: Text(
              '$number',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  final String timeText;

  const _TimeChip({required this.timeText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Text(
        timeText.replaceAll(' ', '\n'),
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF374151),
          height: 1.15,
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.6;

    const double dashHeight = 5.0;
    const double dashSpace = 5.0;
    double startY = 0.0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, (startY + dashHeight).clamp(0, size.height)),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

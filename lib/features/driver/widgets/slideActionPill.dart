import 'package:flutter/material.dart';

class TripSlideControllerWidget extends StatefulWidget {
  final String startLabel;
  final String activeLabel;
  final VoidCallback? onStartLiveLocation;
  final VoidCallback? onStopLiveLocation;
  final VoidCallback? onCompletedTap;
  final Color startBackgroundColor;
  final Color activeBackgroundColor;
  final Color thumbColor;
  final Color startIconColor;
  final Color activeIconColor;
  final Color textColor;
  final double height;
  final IconData startIcon;
  final IconData activeIcon;
  final double slideThreshold;

  const TripSlideControllerWidget({
    super.key,
    this.startLabel = 'Start Trip',
    this.activeLabel = 'End Trip',
    this.onStartLiveLocation,
    this.onStopLiveLocation,
    this.onCompletedTap,
    this.startBackgroundColor = const Color(0xFF14A39B),
    this.activeBackgroundColor = const Color(
      0xFFE11D48,
    ), // لون مميز أثناء الرحلة
    this.thumbColor = Colors.white,
    this.startIconColor = const Color(0xFF14A39B),
    this.activeIconColor = const Color(0xFFE11D48),
    this.textColor = Colors.white,
    this.height = 56,
    this.startIcon = Icons.keyboard_double_arrow_right,
    this.activeIcon = Icons.location_on_rounded,
    this.slideThreshold = 0.65,
  });

  @override
  State<TripSlideControllerWidget> createState() =>
      _TripSlideControllerWidgetState();
}

class _TripSlideControllerWidgetState extends State<TripSlideControllerWidget> {
  double _dragOffset = 0.0;
  bool _isDragging = false;
  bool _isTripActive = false;

  void _startTrip() {
    setState(() {
      _isTripActive = true;
      _dragOffset = 0.0;
      _isDragging = false;
    });
    widget.onStartLiveLocation?.call();
  }

  void endTrip() {
    if (!_isTripActive) return;
    setState(() {
      _isTripActive = false;
      _dragOffset = 0.0;
      _isDragging = false;
    });
    widget.onStopLiveLocation?.call();
  }

  @override
  Widget build(BuildContext context) {
    const double padding = 5.0;
    final double thumbSize = widget.height - (padding * 2);

    final String currentLabel = _isTripActive
        ? widget.activeLabel
        : widget.startLabel;
    final Color currentBgColor = _isTripActive
        ? widget.activeBackgroundColor
        : widget.startBackgroundColor;
    final Color currentIconColor = _isTripActive
        ? widget.activeIconColor
        : widget.startIconColor;
    final IconData currentIcon = _isTripActive
        ? widget.activeIcon
        : widget.startIcon;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double innerWidth = (constraints.maxWidth - (padding * 2)).clamp(
          0.0,
          double.infinity,
        );
        final double maxDrag = (innerWidth - thumbSize).clamp(
          0.0,
          double.infinity,
        );

        final double progress = maxDrag == 0
            ? 0.0
            : (_dragOffset / maxDrag).clamp(0.0, 1.0);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: widget.height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: currentBgColor,
            borderRadius: BorderRadius.circular(widget.height / 2),
          ),
          padding: const EdgeInsets.all(padding),
          child: _isTripActive
              ? _buildActiveTripButton(
                  label: currentLabel,
                  icon: currentIcon,
                  iconColor: currentIconColor,
                  thumbSize: thumbSize,
                )
              : _buildSlideToStart(
                  label: currentLabel,
                  icon: currentIcon,
                  iconColor: currentIconColor,
                  thumbSize: thumbSize,
                  maxDrag: maxDrag,
                  progress: progress,
                ),
        );
      },
    );
  }

  // وضع السحب لبدء الرحلة
  Widget _buildSlideToStart({
    required String label,
    required IconData icon,
    required Color iconColor,
    required double thumbSize,
    required double maxDrag,
    required double progress,
  }) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Center(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: progress > 0.55 ? 0.2 : 1.0,
            child: Text(
              label,
              style: TextStyle(
                color: widget.textColor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: _isDragging
              ? Duration.zero
              : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          left: _dragOffset,
          top: 0,
          bottom: 0,
          child: GestureDetector(
            onHorizontalDragStart: (_) {
              setState(() => _isDragging = true);
            },
            onHorizontalDragUpdate: (details) {
              setState(() {
                _dragOffset = (_dragOffset + details.delta.dx).clamp(
                  0.0,
                  maxDrag,
                );
              });
            },
            onHorizontalDragEnd: (_) {
              setState(() => _isDragging = false);
              if (maxDrag > 0 &&
                  _dragOffset >= maxDrag * widget.slideThreshold) {
                _startTrip();
              } else {
                setState(() => _dragOffset = 0.0);
              }
            },
            onHorizontalDragCancel: () {
              setState(() {
                _isDragging = false;
                _dragOffset = 0.0;
              });
            },
            child: Container(
              width: thumbSize,
              height: thumbSize,
              decoration: BoxDecoration(
                color: widget.thumbColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: thumbSize * 0.5),
            ),
          ),
        ),
      ],
    );
  }

  // وضع الرحلة الجارية (بلون مميز وجاهز لإنهاء الرحلة وإيقاف الـ Live Location)
  Widget _buildActiveTripButton({
    required String label,
    required IconData icon,
    required Color iconColor,
    required double thumbSize,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(widget.height / 2),
      onTap: () {
        if (widget.onCompletedTap != null) {
          widget.onCompletedTap!();
        } else {
          endTrip();
        }
      },
      child: Row(
        children: [
          Container(
            width: thumbSize,
            height: thumbSize,
            decoration: BoxDecoration(
              color: widget.thumbColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: thumbSize * 0.5),
          ),
          Expanded(
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
          SizedBox(width: thumbSize), // لموازنة النص في المنتصف تماماً
        ],
      ),
    );
  }
}

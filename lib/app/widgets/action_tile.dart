import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ActionTile extends StatefulWidget {
  const ActionTile({
    super.key,
    required this.iconAsset,
    required this.iconBackground,
    required this.title,
    required this.onTap,
    this.swipeThreshold = 0.75,
  });

  final String iconAsset;
  final Color iconBackground;
  final String title;
  final VoidCallback onTap;
  final double swipeThreshold;

  @override
  State<ActionTile> createState() => _ActionTileState();
}

class _ActionTileState extends State<ActionTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _dragOffset = 0;
  bool _triggered = false;

  static const double _knobSize = 44;
  static const double _horizontalPadding = 7;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    )..addListener(() {
        setState(() {});
      });
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details, double maxDrag) {
    if (_triggered) return;

    _controller.stop();
    final next = (_dragOffset + details.delta.dx).clamp(0.0, maxDrag);
    setState(() {
      _dragOffset = next;
    });
  }

  Future<void> _onHorizontalDragEnd(double maxDrag) async {
    if (_triggered) return;

    final progress = maxDrag == 0 ? 0.0 : _dragOffset / maxDrag;
    if (progress >= widget.swipeThreshold) {
      _triggered = true;

      final anim = Tween<double>(begin: _dragOffset, end: maxDrag).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller.reset();
      void listener() {
        _dragOffset = anim.value;
      }

      anim.addListener(listener);
      await _controller.forward();
      anim.removeListener(listener);

      if (!mounted) return;
      HapticFeedback.mediumImpact();
      widget.onTap();

      await Future<void>.delayed(const Duration(milliseconds: 180));
      if (!mounted) return;
      setState(() {
        _dragOffset = 0;
        _triggered = false;
      });
    } else {
      final anim = Tween<double>(begin: _dragOffset, end: 0.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller.reset();
      void listener() {
        _dragOffset = anim.value;
      }

      anim.addListener(listener);
      await _controller.forward();
      anim.removeListener(listener);

      if (!mounted) return;
      setState(() {
        _dragOffset = 0;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalWidth = MediaQuery.sizeOf(context).width - 32;
    final maxDrag = (totalWidth - _knobSize - (_horizontalPadding * 2) - 8)
        .clamp(100.0, 400.0);
    final progress = (maxDrag == 0 ? 0.0 : _dragOffset / maxDrag).clamp(0.0, 1.0);
    final textOpacity = (1.0 - (progress * 1.6)).clamp(0.0, 1.0);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (d) => _onHorizontalDragUpdate(d, maxDrag),
      onHorizontalDragEnd: (_) => _onHorizontalDragEnd(maxDrag),
      onHorizontalDragCancel: () => _onHorizontalDragEnd(maxDrag),
      child: Container(
        height: 58,
        padding: const EdgeInsets.fromLTRB(
          _horizontalPadding,
          _horizontalPadding,
          15,
          _horizontalPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Opacity(
              opacity: textOpacity,
              child: Row(
                children: [
                  const SizedBox(width: _knobSize + 16),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: AppTextStyles.sheetOption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SvgPicture.asset(AppAssets.doubleArrow),
                ],
              ),
            ),
            Transform.translate(
              offset: Offset(_dragOffset, 0),
              child: Container(
                width: _knobSize,
                height: _knobSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: widget.iconBackground,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  widget.iconAsset,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
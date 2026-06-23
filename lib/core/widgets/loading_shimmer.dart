import 'package:flutter/material.dart';

class EnterpriseLoadingShimmer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const EnterpriseLoadingShimmer({
    super.key,
    this.width = double.infinity,
    this.height = 100,
    this.borderRadius = 8,
  });

  @override
  State<EnterpriseLoadingShimmer> createState() => _EnterpriseLoadingShimmerState();
}

class _EnterpriseLoadingShimmerState extends State<EnterpriseLoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final theme = Theme.of(context);
    _colorAnimation = ColorTween(
      begin: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      end: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.8),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: _colorAnimation.value,
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
        );
      },
    );
  }
}

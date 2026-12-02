import 'dart:math' as math;

import 'package:flutter/material.dart';

class ResponsiveFilterBar extends StatelessWidget {
  const ResponsiveFilterBar({
    super.key,
    required this.child,
    this.minWidth = 760,
    this.mobileBreakpoint = 720,
  });

  final Widget child;
  final double minWidth;
  final double mobileBreakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < mobileBreakpoint) {
          return _MobileFilterLayout(
            width: constraints.maxWidth,
            child: child,
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: math.max(constraints.maxWidth, minWidth),
            child: child,
          ),
        );
      },
    );
  }
}

class ResponsiveFilterPanel extends StatelessWidget {
  const ResponsiveFilterPanel({
    super.key,
    required this.child,
    this.title = 'Filtros de Búsqueda',
    this.mobileBreakpoint = 720,
    this.showTitleOnDesktop = false,
  });

  final Widget child;
  final String title;
  final double mobileBreakpoint;
  final bool showTitleOnDesktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= mobileBreakpoint) {
          if (!showTitleOnDesktop) return child;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              child,
            ],
          );
        }

        return Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            childrenPadding: const EdgeInsets.only(top: 8),
            initiallyExpanded: false,
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [child],
          ),
        );
      },
    );
  }
}

class _MobileFilterLayout extends StatelessWidget {
  const _MobileFilterLayout({
    required this.width,
    required this.child,
  });

  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final children = child is Row ? (child as Row).children : [child];
    final visibleChildren = children
        .where((widget) => !_isHorizontalSpacer(widget))
        .map(_unwrapFlexible)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < visibleChildren.length; index++) ...[
          SizedBox(
            width: width,
            child: visibleChildren[index],
          ),
          if (index < visibleChildren.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }

  bool _isHorizontalSpacer(Widget widget) {
    return widget is SizedBox &&
        widget.width != null &&
        widget.width! > 0 &&
        (widget.height == null || widget.height == 0) &&
        widget.child == null;
  }

  Widget _unwrapFlexible(Widget widget) {
    if (widget is Flexible) return widget.child;
    if (widget is Expanded) return widget.child;
    return widget;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme.dart';
import 'scenes.dart';

/// The picture at the top of a page, with the page's white panel rising over it.
/// Goes first in the page's list, under a [sceneAppBar].
class SceneHeader extends StatelessWidget {
  const SceneHeader({super.key, required this.scene, this.badge});

  final Scene scene;

  /// Sits across the edge of the panel, e.g. a person's initials.
  final Widget? badge;

  static const _panel = 24.0;
  static const _badge = 76.0;

  @override
  Widget build(BuildContext context) {
    final height = 176 + MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: badge == null ? height : height + _badge / 2 - _panel / 2,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height,
            child: ScenePicture(scene),
          ),
          Positioned(
            top: height - _panel,
            left: 0,
            right: 0,
            bottom: -1,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(_panel),
                ),
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              left: AppTheme.edgeSpace - 4,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: badge,
              ),
            ),
        ],
      ),
    );
  }
}

/// Clear over the picture, white once the page is scrolled. Use with
/// `extendBodyBehindAppBar: true`.
AppBar sceneAppBar({List<Widget> actions = const []}) => AppBar(
  backgroundColor: WidgetStateColor.resolveWith(
    (s) => s.contains(WidgetState.scrolledUnder)
        ? Colors.white
        : Colors.white.withValues(alpha: 0),
  ),
  scrolledUnderElevation: 0,
  systemOverlayStyle: SystemUiOverlayStyle.dark,
  actions: actions,
  actionsPadding: const EdgeInsets.only(right: AppTheme.edgeSpace - 4),
);

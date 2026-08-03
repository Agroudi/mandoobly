import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/forest_theme.dart';

/// Standard screen chrome for the app.
///
/// Provides the ivory-forest background, a translucent app bar matching the
/// Figma header, and a responsive content width so tablets and foldables do
/// not stretch a phone layout across the full display.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.titleWidget,
    this.actions,
    this.showBackButton = true,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.padded = true,
    this.extendBodyBehindAppBar = false,
    this.backgroundColor,
    this.maxContentWidth = 640,
  });

  final Widget body;
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final bool showBackButton;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;

  /// Applies the standard 20pt horizontal gutter.
  final bool padded;
  final bool extendBodyBehindAppBar;
  final Color? backgroundColor;
  final double maxContentWidth;

  @override
  Widget build(BuildContext context) {
    final hasAppBar = title != null || titleWidget != null || actions != null;

    Widget content = body;
    if (padded) {
      content = Padding(padding: ForestSpacing.gutterH, child: content);
    }

    // Centre and cap the content on wide screens.
    content = Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxContentWidth),
        child: content,
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: ForestColors.background,
      ),
      child: Scaffold(
        backgroundColor: backgroundColor ?? ForestColors.background,
        extendBody: true,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        appBar: hasAppBar
            ? AppBar(
                automaticallyImplyLeading: showBackButton,
                leading: showBackButton && Navigator.canPop(context)
                    ? IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded,
                            size: 20),
                        onPressed: () => Navigator.maybePop(context),
                        tooltip: MaterialLocalizations.of(context)
                            .backButtonTooltip,
                      )
                    : null,
                title: titleWidget ?? (title == null ? null : Text(title!)),
                actions: actions,
              )
            : null,
        body: SafeArea(
          top: !extendBodyBehindAppBar && !hasAppBar,
          bottom: false,
          child: content,
        ),
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
      ),
    );
  }
}

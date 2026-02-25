import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

/// A wrapper widget that provides consistent safe area behavior across all screens
/// This ensures no content goes out of view on Android devices with notches or status bars
class SafeAreaWrapper extends StatelessWidget {
  final Widget child;
  final bool maintainBottomViewPadding;
  final EdgeInsets? minimum;
  final Color? backgroundColor;

  const SafeAreaWrapper({
    super.key,
    required this.child,
    this.maintainBottomViewPadding = true,
    this.minimum,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: backgroundColor ?? Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: SafeArea(
        maintainBottomViewPadding: maintainBottomViewPadding,
        minimum: minimum ?? EdgeInsets.zero,
        child: child,
      ),
    );
  }
}

/// A specialized safe area wrapper for screens with custom app bars
class ScreenSafeArea extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool primary;

  const ScreenSafeArea({
    super.key,
    required this.child,
    this.appBar,
    this.drawer,
    this.endDrawer,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.primary = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.white,
      appBar: appBar,
      drawer: drawer,
      endDrawer: endDrawer,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      primary: primary,
      body: SafeAreaWrapper(
        backgroundColor: backgroundColor,
        child: child,
      ),
    );
  }
}

/// A safe area wrapper specifically for full-screen content (like splash screens)
class FullScreenSafeArea extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final bool maintainBottomViewPadding;

  const FullScreenSafeArea({
    super.key,
    required this.child,
    this.backgroundColor,
    this.maintainBottomViewPadding = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.white,
      child: SafeAreaWrapper(
        backgroundColor: backgroundColor,
        maintainBottomViewPadding: maintainBottomViewPadding,
        child: child,
      ),
    );
  }
}

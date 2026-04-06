// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $ImagesGen {
  const $ImagesGen();

  /// File path: images/all_set.png
  AssetGenImage get allSet => const AssetGenImage('images/all_set.png');

  /// File path: images/all_set_bg.png
  AssetGenImage get allSetBg => const AssetGenImage('images/all_set_bg.png');

  /// File path: images/onboarding_calendar.png
  AssetGenImage get onboardingCalendar =>
      const AssetGenImage('images/onboarding_calendar.png');

  /// File path: images/onboarding_expense.png
  AssetGenImage get onboardingExpense =>
      const AssetGenImage('images/onboarding_expense.png');

  /// File path: images/onboarding_messaging.png
  AssetGenImage get onboardingMessaging =>
      const AssetGenImage('images/onboarding_messaging.png');

  /// File path: images/onboardng_co_parenting.png
  AssetGenImage get onboardngCoParenting =>
      const AssetGenImage('images/onboardng_co_parenting.png');

  /// File path: images/password_closed.png
  AssetGenImage get passwordClosed =>
      const AssetGenImage('images/password_closed.png');

  /// File path: images/password_open.png
  AssetGenImage get passwordOpen =>
      const AssetGenImage('images/password_open.png');

  /// File path: images/welcome_bg.png
  AssetGenImage get welcomeBg => const AssetGenImage('images/welcome_bg.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    allSet,
    allSetBg,
    onboardingCalendar,
    onboardingExpense,
    onboardingMessaging,
    onboardngCoParenting,
    passwordClosed,
    passwordOpen,
    welcomeBg,
  ];
}

class Assets {
  const Assets._();

  static const $ImagesGen images = $ImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

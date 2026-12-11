// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ic_bug.svg
  SvgGenImage get icBug => const SvgGenImage('assets/icons/ic_bug.svg');

  /// File path: assets/icons/ic_check_all.svg
  SvgGenImage get icCheckAll =>
      const SvgGenImage('assets/icons/ic_check_all.svg');

  /// File path: assets/icons/ic_chevron_down.svg
  SvgGenImage get icChevronDown =>
      const SvgGenImage('assets/icons/ic_chevron_down.svg');

  /// File path: assets/icons/ic_document.svg
  SvgGenImage get icDocument =>
      const SvgGenImage('assets/icons/ic_document.svg');

  /// File path: assets/icons/ic_info.svg
  SvgGenImage get icInfo => const SvgGenImage('assets/icons/ic_info.svg');

  /// File path: assets/icons/ic_language.svg
  SvgGenImage get icLanguage =>
      const SvgGenImage('assets/icons/ic_language.svg');

  /// File path: assets/icons/ic_link.svg
  SvgGenImage get icLink => const SvgGenImage('assets/icons/ic_link.svg');

  /// File path: assets/icons/ic_megaphone.svg
  SvgGenImage get icMegaphone =>
      const SvgGenImage('assets/icons/ic_megaphone.svg');

  /// File path: assets/icons/ic_notification.svg
  SvgGenImage get icNotification =>
      const SvgGenImage('assets/icons/ic_notification.svg');

  /// File path: assets/icons/ic_settings.svg
  SvgGenImage get icSettings =>
      const SvgGenImage('assets/icons/ic_settings.svg');

  /// File path: assets/icons/ic_theme.svg
  SvgGenImage get icTheme => const SvgGenImage('assets/icons/ic_theme.svg');

  /// File path: assets/icons/ic_video.svg
  SvgGenImage get icVideo => const SvgGenImage('assets/icons/ic_video.svg');

  /// File path: assets/icons/ic_warning.svg
  SvgGenImage get icWarning => const SvgGenImage('assets/icons/ic_warning.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    icBug,
    icCheckAll,
    icChevronDown,
    icDocument,
    icInfo,
    icLanguage,
    icLink,
    icMegaphone,
    icNotification,
    icSettings,
    icTheme,
    icVideo,
    icWarning,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/10mslogo-svg.svg
  SvgGenImage get a10mslogoSvg =>
      const SvgGenImage('assets/images/10mslogo-svg.svg');

  /// List of all assets
  List<SvgGenImage> get values => [a10mslogoSvg];
}

class $AssetsJsonGen {
  const $AssetsJsonGen();

  /// File path: assets/json/notices.json
  String get notices => 'assets/json/notices.json';

  /// List of all assets
  List<String> get values => [notices];
}

class $AssetsTranslationsGen {
  const $AssetsTranslationsGen();

  /// File path: assets/translations/bn.json
  String get bn => 'assets/translations/bn.json';

  /// File path: assets/translations/en.json
  String get en => 'assets/translations/en.json';

  /// List of all assets
  List<String> get values => [bn, en];
}

abstract final class Assets {
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsJsonGen json = $AssetsJsonGen();
  static const $AssetsTranslationsGen translations = $AssetsTranslationsGen();
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

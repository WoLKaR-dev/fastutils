import 'dart:ui';

import 'package:fastutils/fastutils.dart';

class FastUtilsOptions {
  /// Uses this font for headers only (h1-h6).
  ///
  /// Will be overriden if given another fontFamily when
  /// calling .h1-6(...)
  String? headerFontFamily;

  /// Determines strong headers bold weight.
  /// This weight will be shown if the text is marked as `bold`.
  /// Strong headers: h1, h2, h3.
  FontWeight? strongHeaderBoldWeight;

  /// Determines soft headers bold weight.
  /// This weight will be shown if the text is marked as `bold`.
  /// Soft headers: h4, h5, h6.
  FontWeight? softHeaderBoldWeight;

  /// Determines paragraph's default weight when `bold` is true.
  FontWeight? paragraphBoldWeight;

  /// Determines if device locale should be used.
  /// This only affects some features, such as human-readable id.
  /// If the locale language is not included, will fallback to `en`.
  ///
  /// If useLocale is not set, will equal to `false`.
  bool? useLocale;

  /// FastUtils options constructor
  FastUtilsOptions({
    this.headerFontFamily,
    this.strongHeaderBoldWeight = FontWeight.w900,
    this.softHeaderBoldWeight = FontWeight.w700,
    this.paragraphBoldWeight = FontWeight.w600,
    this.useLocale = false,
  });
}

class WebInitializationOptions {
  /// Determines if persistence mode is being used.
  /// This mode will only be activated in [WebPersistenceMode.fileSystemAccessApi]
  /// and will save the web directory to the browser's local storage.
  ///
  /// Defaults to false.
  bool? persistenceMode;

  WebInitializationOptions({this.persistenceMode = false});
}

import 'package:fastutils/fastutils.dart';

class FastUtilsOptions {
  /// Uses this font for headers only (h1-h6).
  ///
  /// Will be overriden if given another fontFamily when
  /// calling .h1-6(...)
  String? headerFontFamily;

  /// Determines if device locale should be used.
  /// This only affects some features, such as human-readable id.
  /// If the locale language is not included, will fallback to `en`.
  ///
  /// If useLocale is not set, will equal to `false`.
  bool? useLocale;

  /// FastUtils options constructor
  FastUtilsOptions({this.headerFontFamily, this.useLocale = false});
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

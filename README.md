# FastUtils

![LICENSE](https://img.shields.io/github/license/wolkar-dev/fastutils)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Android](https://img.shields.io/badge/Android-34A853?style=flat&logo=android&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat&logo=linux&logoColor=black)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=flat&logo=windows&logoColor=white)

FastUtils is a Flutter Plugin aimed at speeding development process in Flutter Apps.
It provides a set of utility functions that reduce the need to write boilerplate code for common tasks.

# Installation

FastUtils is not available via `pub.dev` you must add it manually pasting the following code in `pubspec.yaml`.

```yaml
fastutils:
  git:
    url: https://github.com/wolkar-dev/fastutils
```

# Initialization

The following example shows how to initialize FastUtils in your main.dart file.

```dart
import 'package:fastutils/fastutils.dart'; // Import FastUtils (use your correct location) 
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

/// Main App Stateless Page. 
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FastUtils",
      // theme: appTheme, // You can add your theme here
      home: MainAppPage(),
    );
  }
}

/// Main App Page (here we initialize services, load data, and more. )
class MainAppPage extends StatefulWidget {
  const MainAppPage({super.key});

  @override
  State<StatefulWidget> createState() => _MainAppPageState();
}

class _MainAppPageState extends State<MainAppPage> {

  late Future<void> _init;

  @override
  void initState() {
    _init = initialize();
    super.initState();
  }

  Future<void> initialize() async {
    await Future.delayed(Duration.zero); // this is mandatory. 

    if (mounted) await FastUtils().initFastUtils(context, "appName");
    // Important: appName must be constant over app versions. Otherwise, 
    // data will be lost. 
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _init,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // If loaded, you can use here FastUtils components
            return Scaffold(body: Background(child: Scroll(children: [])));
          } else {
            // Else, load your splash screen or loading indicator
            // DO NOT use here FastUtils components, because they will not be initialized yet
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          }
        }
    );
  }
}
```

# Usage Guide

## Saving data with FastUtils

FastUtils allows you to save data on almost all platforms with a few lines of code. You will need to extend two abstract
classes: `DataServiceInterface`, and `AppDataServiceInterface`. Both should be extended with a singleton design.

Here is an example:

```dart
// data_service.dart
class DataService extends DataServiceInterface {
  // This class has lots of methods to save data.

  /// Singleton main instance
  static final DataService _instance =
  DataService._internal();

  /// Private internal constructor
  DataService._internal();

  /// Factory constructor
  factory DataService() => _instance;
}

// appdata_service.dart
class AppDataService extends AppDataServiceInterface {
  ...
}
```

Some methods here can be overriden to meet your needs. There are some methods that are mandatory to override.
Here you have a table with all required information.

| Method to override | Abstract class            | What it should do                |
|--------------------|---------------------------|----------------------------------|
| `loadData`         | `AppDataServiceInterface` | Read data files and inject data. |
| `saveData`         | `AppDataServiceInterface` | Get all app data and save it.    | 

Keep in mind that you can use `DataService`'s methods to code `loadData` and `saveData`.
Here you have a table with all available methods to use:

**General usage**:

| Method            | Description                                                               |
|-------------------|---------------------------------------------------------------------------|
| `initDirectories` | Initializes app directories for `web`, `android`, `linux`, and `windows`. |
| `writeFile`       | Writes a given content into a file.                                       |
| `readFile`        | Reads a previously saved content.                                         |
| `searchFile`      | Checks if a file exists.                                                  |
| `deleteFile`      | Removes an existing file.                                                 |

**Web-only methods**: These methods can be *overriden*, but should not be called directly.

| Method                 | Description                                                        |
|------------------------|--------------------------------------------------------------------|
| `initWebDirectory`     | Initializes web directories.                                       |
| `activateWebDirectory` | Activates web directories. Call only if using FileSystemAccessApi. |
| `changeWebDirectory`   | Changes a web directory. Call only if using FileSystemAccessApi.   |
| `writeWebFile`         | Writes content to a file or key.                                   |
| `readWebFile`          | Reads content associated to a file or key.                         |
| `deleteWebFile`        | Deletes data associated to a file or key.                          |
| `searchWebFile`        | Checks if a given file name or key exists.                         |

If you want to use `DataService`, remember to execute `DataService().initDirectories(...)` in app
initialization:

> **Important note when working with FileSystemAccessApi**
>
> Web browsers blocks access by default without user interaction. To use this feature, you will need to execute first
> `initWebDirectory` using FileSystemAccessApi mode, and then make the user interact with the page to call
> `activateWebDirectory`. If a folder was picked before and `initWebDirectory` was initialized using `persistence`, the
> access will be instant. Otherwise, a directory picker will be shown.

```dart
// other code
Future<void> initialize() async {
  await Future.delay(Duration.none); // Must be included

  if (mounted) await FastUtils().initFastUtils(context, 'test_app');

  await DataService().initDirectories(FastUtils().appName);

  // Here you can load data
  await AppDataService().loadData();
}
// other code
```

## Keeping data secure

> **Under Devlopment**
>
> This feature is only available on **Android**. Other platforms will be added eventually.

FastUtils includes a singleton to help encrypt data on **Android**. This singleton is called
`FastUtilsCryptoService`. Here you have singleton methods.

| Method                         | Description                                                 |
|--------------------------------|-------------------------------------------------------------|
| `encryptContent`               | Encrypts securely the given data.                           |
| `decryptContent`               | Decrypts securely the given data.                           |
| `isEncrypted`                  | Determines if content is encrypted.                         |
| `existsSharedPreferencesKey`   | Determines if a shared preferences key exists.              |
| `getSharedPreferencesValue`    | Gets the encrypted shared preferences value and decodes it. |
| `putSharedPreferencesValue`    | Encodes a content and writes it to shared preferences.      |
| `removeSharedPreferencesValue` | Removes a given key from shared preferences.                |

By default, all data saved on **Android** will be encrypted.

### Securing databases with FastUtils on Android

There are several other ways to encrypt data. For instance, `Drift` needs a secret key to encrypt data manually.
FastUtils helps to manage those secret keys and keep them encrypted and secure. Let's create a secret key to encrypt
some files with `AppDataService`:

```dart
// import fastutils here
final secretKey = await
AppDataService
().getOrCreateSecretKey
("my_secret_key
"
);
// use here secret key
// you can remove also the created secret key
await AppDataService().removeSecretKey('my_secret_key'); 
```



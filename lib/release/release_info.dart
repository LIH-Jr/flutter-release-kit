import 'package:package_info_plus/package_info_plus.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

import 'env.dart';

/// What is running on this device: env, store version and OTA patch.
class ReleaseInfo {
  const ReleaseInfo({
    required this.env,
    required this.version,
    required this.build,
    this.patch,
  });

  final String env;
  final String version;
  final String build;
  final int? patch;

  String get label =>
      patch == null ? '$version ($build)' : '$version ($build) · patch $patch';

  static Future<ReleaseInfo> load() async {
    final info = await PackageInfo.fromPlatform();
    final patch = await ShorebirdUpdater().readCurrentPatch().catchError(
      (_) => null,
    );
    return ReleaseInfo(
      env: Env.name,
      version: info.version,
      build: info.buildNumber,
      patch: patch?.number,
    );
  }
}

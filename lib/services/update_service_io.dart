import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

import 'update_info.dart';

const String versionFileUrl =
    'https://raw.githubusercontent.com/smietanas/nihingolab/main/version.json';

Future<UpdateInfo?> checkForUpdate() async {
  try {
    final url = Uri.parse(
      '$versionFileUrl?t=${DateTime.now().millisecondsSinceEpoch}',
    );
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) return null;

    final data = jsonDecode(response.body);
    if (data is! Map) return null;

    final remoteVersion = data['version']?.toString().trim() ?? '';
    final apkUrl = data['url']?.toString().trim() ?? '';
    if (remoteVersion.isEmpty || apkUrl.isEmpty) return null;

    final package = await PackageInfo.fromPlatform();
    if (remoteVersion == package.version) return null;

    return UpdateInfo(version: remoteVersion, url: apkUrl);
  } catch (_) {
    return null;
  }
}

Future<void> downloadAndInstall(String url) async {
  final directory =
      await getExternalStorageDirectory() ?? await getTemporaryDirectory();
  final file = File('${directory.path}/nihingolab-update.apk');
  if (file.existsSync()) {
    file.deleteSync();
  }

  final request = http.Request('GET', Uri.parse(url));
  final response = await http.Client().send(request);
  final sink = file.openWrite();
  await response.stream.pipe(sink);
  await sink.flush();
  await sink.close();

  await OpenFilex.open(
    file.path,
    type: 'application/vnd.android.package-archive',
  );
}

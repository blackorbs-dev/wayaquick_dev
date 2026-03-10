import 'dart:io';

import 'package:csv/csv.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wayaquick/constants/colors.dart';

mixin TerminalMixin {
  exportToCsv(List<List<dynamic>> data, String name) async {
    /*   var status = await Permission.storage.request();
    if (!status.isGranted) {
      return;
    } */

    String csvData = const CsvEncoder().convert(data);

    final directory =
        Platform.isAndroid ? (await getDownloadsDirectory())!.path : (await getApplicationDocumentsDirectory()).path;
    final path = '$directory/$name.csv';

    final file = File(path);
    showSnackBar(content: 'File Exported', title: 'success');
    await file.writeAsString(csvData);
    Share.shareXFiles([XFile(file.path)], subject: 'Csv file');
    /*  await SaverGallery.saveFile(
      filePath: file.path,
      fileName: "joshssss.csv",
    //  androidRelativePath: "/storage/emulated/0/Download",
      skipIfExists: false,
    ); */

    print('CSV file saved at: $path');
  }

  void showSnackBar({required String content, String? title}) {
    Get.showSnackbar(
      GetSnackBar(
        title: title ?? 'Error',
        message: content,
        duration: const Duration(seconds: 3),
        backgroundColor: kPrimaryColor,
      ),
    );
  }

  Future<void> shareCSV(List<List<dynamic>> data) async {
    var status = await Permission.storage.request();
    if (!status.isGranted) {
      return;
    }
    // Convert the data to CSV format
    String csvData = const CsvEncoder().convert(data);

    Share.share(csvData, subject: 'Csv file');
  }
}

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ExportHelper {
  static Future<void> exportToCsv(List<List<dynamic>> data, String fileName) async {
    // Manually format CSV to bypass library issues for now
    String csv = data.map((row) => row.join(',')).join('\n');

    final directory = await getApplicationDocumentsDirectory();
    final path = "${directory.path}/$fileName.csv";
    final file = File(path);
    await file.writeAsString(csv);
    
    await Share.shareXFiles([XFile(path)], text: 'Workout Data Export');
  }
}

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DropzoneUI extends StatefulWidget {
  DropzoneUI({super.key, required this.onFilePicked});

  Function(String) onFilePicked;

  @override
  _DropzoneUIState createState() => _DropzoneUIState();
}

class _DropzoneUIState extends State<DropzoneUI> {
  String? fileName;

  Future<String?> saveGpxFile(File pickedFile) async {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = basename(pickedFile.path);
    final savedPath = join(appDir.path, fileName);
    final newFile = await pickedFile.copy(savedPath);
    return newFile.path;
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any);
    if (result != null && result.files.single.path != null) {
      setState(() {
        fileName = result.files.single.name;
      });

      final file = File(result.files.single.path!);
      final savedPath = await saveGpxFile(file);

      widget.onFilePicked(savedPath!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickFile,
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.05),
          border: Border.all(color: Colors.grey, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_upload, size: 40, color: Colors.grey),
            8.height,
            Text(
              'Tekan untuk mengambil file gpx.',
              style: context.text.bodySmall!.withColor(Colors.grey),
            ),
            if (fileName != null) ...[
              SizedBox(height: 10),
              Text(
                fileName!,
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

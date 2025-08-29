import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/widgets/custome_filled_button.dart';
import 'package:hijact_basecamp/presentation/widgets/custome_input_outline.dart';
import 'package:hijact_basecamp/presentation/widgets/dropzone_ui.dart';

class AddMapModal extends StatelessWidget {
  AddMapModal({
    super.key,
    required this.nameController,
    required this.locationController,
    required this.onFilePicked,
    required this.onSubmit,
  });

  TextEditingController nameController;
  TextEditingController locationController;
  Function(String) onFilePicked;
  Function() onSubmit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom, // keyboard-safe
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: ListView(
          shrinkWrap: true,
          children: [
            Text('Tambah Map', style: context.text.titleMedium),
            Text(
              'Masukkan file gpx gunung yang akan dituju.',
              style: context.text.bodySmall,
            ),
            32.height,
            CustomeInputBorder(
              controller: nameController,
              hint: "Gunung Panderman",
              label: "Nama Gunung",
            ),
            16.height,
            CustomeInputBorder(
              controller: locationController,
              hint: "Kabupaten Mojokerto, Jawa Timur",
              label: "Lokasi",
              maxLines: 2,
            ),
            16.height,
            DropzoneUI(onFilePicked: onFilePicked),
            16.height,
            CustomeFilledButton(title: "Tambah Map", onPressed: onSubmit),
            48.height,
          ],
        ),
      ),
    );
  }
}

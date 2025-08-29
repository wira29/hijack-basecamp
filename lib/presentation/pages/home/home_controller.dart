import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/presentation/pages/home/home_screen.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/add_modal.dart';
import 'package:hijact_basecamp/presentation/providers/maps_notifier.dart';

mixin HomeController<T extends HomeScreen> on ConsumerState<T> {
  TextEditingController nameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  String filePath = "";

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref.read(mapsNotifierProvider.notifier).getAllMaps();
    });
  }

  void showAddMaps(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return AddMapModal(
          nameController: nameController,
          locationController: locationController,
          onFilePicked: (path) {
            setState(() {
              filePath = path;
            });
          },
          onSubmit: () {
            ref
                .read(createMapNotifierProvider.notifier)
                .create(
                  MountainMap(
                    name: nameController.text,
                    location: locationController.text,
                    file: filePath,
                  ),
                );
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void showDeleteConfirmation(BuildContext context, MountainMap data) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text("Konfirmasi Hapus", style: context.text.titleMedium),
            content: Text(
              "Apakah Anda yakin ingin menghapus item ini?",
              style: context.text.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(), // Tutup dialog
                child: const Text("Batal"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.of(context).pop(); // Tutup dialog

                  ref.read(deleteMapNotifierProvider.notifier).delete(data);
                },
                child: Text(
                  "Hapus",
                  style: context.text.titleSmall!.withColor(
                    ColorPallete.onPrimary,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}

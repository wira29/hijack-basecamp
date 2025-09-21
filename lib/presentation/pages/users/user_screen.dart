import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/domain/entities/simaksi.dart';
import 'package:hijact_basecamp/presentation/pages/users/user_controller.dart';
import 'package:hijact_basecamp/presentation/providers/simaksi_notifier.dart';
import 'package:hijact_basecamp/presentation/widgets/custome_filled_button.dart';

class UserScreen extends ConsumerStatefulWidget {
  const UserScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _UserScreenState();
}

class _UserScreenState extends ConsumerState<UserScreen> with UserController {
  @override
  Widget build(BuildContext context) {
    final simaksiProvider = ref.watch(simaksiNotifierProvider);

    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          child: SvgPicture.asset("assets/icons/general-illustrations.svg"),
        ),
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("List Pendaki", style: context.text.titleMedium),

                  16.height,
                  Expanded(
                    child: simaksiProvider.when(
                      data: (data) {
                        if (data == null || data.isEmpty) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/icons/map.svg"),
                              Text(
                                "Tidak ada simaksi yang tersedia",
                                style: context.text.titleSmall!.withColor(
                                  ColorPallete.textDisabled,
                                ),
                              ),
                            ],
                          );
                        }
                        return ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            return SimaksiItem(simaksi: data[index]);
                          },
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.only(top: 16),
                        );
                      },
                      error: (e, s) {
                        return SizedBox();
                      },
                      loading: () => Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 24,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorPallete.secondary,
              padding: EdgeInsets.all(16),
              shape: CircleBorder(),
            ),
            child: Icon(Icons.add, size: 24, color: ColorPallete.onSecondary),
          ),
        ),
      ],
    );
  }
}

class SimaksiItem extends StatelessWidget {
  const SimaksiItem({super.key, required this.simaksi});

  final Simaksi simaksi;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: ColorPallete.secondary,
                child: Text(
                  simaksi.namaKetua.substring(0, 1).toUpperCase(),
                  style: context.text.bodyLarge!.withColor(Colors.white),
                ), // inisial user
              ),
              16.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            simaksi.namaKetua,
                            style: context.text.labelLarge!.weight(
                              Weight.semiBold,
                            ),
                          ),
                        ),
                        Text(
                          "${simaksi.anggota.length + 1} orang",
                          style: context.text.bodyMedium!
                              .withColor(ColorPallete.primary)
                              .weight(Weight.semiBold),
                        ),
                      ],
                    ),
                    Text(
                      "${simaksi.nomorDarurat} (${simaksi.hubungan})",
                      style: context.text.bodySmall,
                    ),
                    Text(simaksi.alamat, style: context.text.bodySmall),
                    Row(
                      children: [
                        Text(
                          "Masuk: ",
                          style: context.text.bodySmall!.weight(
                            Weight.semiBold,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            simaksi.tanggal,
                            style: context.text.bodySmall,
                          ),
                        ),
                      ],
                    ),
                    16.height,
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: CustomeFilledButton(
                  title: "Hubungi Nomor Darurat",
                  onPressed: () {},
                ),
              ),
              8.width,
              IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
            ],
          ),
        ],
      ),
    );
  }
}

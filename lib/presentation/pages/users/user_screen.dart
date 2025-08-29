import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/widgets/custome_filled_button.dart';

class UserScreen extends ConsumerStatefulWidget {
  const UserScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _UserScreenState();
}

class _UserScreenState extends ConsumerState<UserScreen> {
  @override
  Widget build(BuildContext context) {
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
                    child: ListView(
                      children: [
                        Container(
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
                                      "A",
                                      style: context.text.bodyLarge!.withColor(
                                        Colors.white,
                                      ),
                                    ), // inisial user
                                  ),
                                  16.width,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Andi Setiawan",
                                                style: context.text.labelLarge!
                                                    .weight(Weight.semiBold),
                                              ),
                                            ),
                                            Text(
                                              "7 orang",
                                              style: context.text.bodyMedium!
                                                  .withColor(
                                                    ColorPallete.primary,
                                                  )
                                                  .weight(Weight.semiBold),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "372172328 (Tektok)",
                                          style: context.text.bodySmall,
                                        ),
                                        Text(
                                          "Jl simpang lima, kab mojokerto, jawa timur",
                                          style: context.text.bodySmall,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "Masuk: ",
                                              style: context.text.bodySmall!
                                                  .weight(Weight.semiBold),
                                            ),
                                            Expanded(
                                              child: Text(
                                                "20 Maret 2023",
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
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.more_vert),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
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

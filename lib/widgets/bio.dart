import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import '../widgets/data_bio.dart';

class ListProfile {
  final String subtitle;
  final IconData iconSet;
  final VoidCallback? onTap;

  ListProfile({required this.subtitle, required this.iconSet, this.onTap});
}

class Bio extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<ListProfile> profileList;
  final String ket;
  final ImageProvider image;

  const Bio({
    super.key,
    required this.title,
    required this.subtitle,
    required this.ket,
    required this.profileList,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            children: [
              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DataBio(title: title, subtitle: subtitle, ket: ket, image: image),
                    const SizedBox(height: 25),

                    Column(
                      children: [
                        ...profileList.map(
                          (list) => Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: list.onTap,
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      list.subtitle,
                                      style: AppTextStyle.text,
                                    ),
                                    const SizedBox(height: 4),
                                    Icon(
                                      list.iconSet,
                                      color: AppColors.darkGray,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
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
    );
  }
}

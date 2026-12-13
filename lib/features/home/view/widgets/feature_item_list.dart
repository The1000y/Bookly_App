// import 'package:bookly_app/core/constants/app_images.dart';
import 'package:bookly_app/features/home/view/widgets/custom-play_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class FeatureItemListView extends StatelessWidget {
  const FeatureItemListView({
    super.key,
    required this.width,
    required this.wantIconPlay,
    this.height = 0,
    required this.image,
  });
  final double width;
  final double height;
  final bool wantIconPlay;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
  width: MediaQuery.of(context).size.width * width,
  height: MediaQuery.of(context).size.height * height,
  clipBehavior: Clip.antiAlias, // بيقص الـ children على شكل الـ borderRadius
  decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
  child: Stack(
    children: [
      Positioned.fill(
        child: CachedNetworkImage(
          imageUrl: image,
          fit: BoxFit.cover, // الصورة تملا الـ container
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
      if (wantIconPlay)
        const Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: EdgeInsets.all(22.0),
            child: CustomPlayButton(),
          ),
        ),
    ],
  ),
);
  }
}

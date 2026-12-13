import 'package:bookly_app/core/constants/app_colors.dart';
import 'package:bookly_app/core/constants/app_strings.dart';
import 'package:bookly_app/core/constants/app_text_style.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:bookly_app/features/home/view/widgets/rate_custom.dart';
import 'package:bookly_app/features/home/view/widgets/feature_item_list.dart';
import 'package:flutter/material.dart';

class BestSellerItem extends StatelessWidget {
  const BestSellerItem({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FeatureItemListView(
          width: 0.29,
          height: 0.2,
          wantIconPlay: false,
          image:
              bookModel.volumeInfo!.imageLinks?.thumbnail ?? AppStrings.defaultImage,
              
        ),
        SizedBox(width: 30),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            
              children: [
                Text(
                  bookModel.volumeInfo!.title ?? 'No Title Founded',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: AppTextStyle.size20WhiteRegular.copyWith(
                    fontFamily: AppStrings.appFont,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  bookModel.volumeInfo!.authors?.firstOrNull ?? 'No Author Founded',
                  style: AppTextStyle.size14WhiteRegular.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.white.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 10),
                RateCustomWidget(wantPrice: true, width: 35),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

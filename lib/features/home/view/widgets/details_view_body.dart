import 'package:bookly_app/core/constants/app_text_style.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:bookly_app/features/home/view/widgets/custom_details-app_bar.dart';
import 'package:bookly_app/features/home/view/widgets/feature_item_list.dart';
import 'package:bookly_app/features/details/view/widgets/price_and_preview_item.dart';
import 'package:bookly_app/features/home/view/widgets/rate_custom.dart';
import 'package:bookly_app/features/details/view/widgets/similer_list_view_items_books.dart';
import 'package:flutter/material.dart';

class DetailsViewBody extends StatelessWidget {
  const DetailsViewBody({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomDetailsAppBar(),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            FeatureItemListView(
              width: 0.5,
              height: 0.31,
              wantIconPlay: false,
              image: bookModel.volumeInfo!.imageLinks?.thumbnail ?? '',
            ),
            SizedBox(height: 28),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                bookModel.volumeInfo?.title ?? '',
                style: AppTextStyle.size30GrayRegular,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 7),
            Text(
              textAlign: TextAlign.center,
      
              'by ${bookModel.volumeInfo?.authors?.first ?? 'Unknown Author'}',
              style: AppTextStyle.size18WhiteSemiBold.copyWith(
                fontStyle: FontStyle.italic,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            SizedBox(height: 16),
            RateCustomWidget(wantPrice: false, width: 0),
            SizedBox(height: 22),
            PriceAndPreviewItem(),
            SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  'You can also like',
                  style: AppTextStyle.size16WhiteRegular.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            SimillerListViewItemBooks(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

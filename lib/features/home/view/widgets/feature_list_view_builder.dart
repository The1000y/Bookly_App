import 'package:bookly_app/core/constants/app_strings.dart';
import 'package:bookly_app/core/constants/app_text_style.dart';
import 'package:bookly_app/core/utils/app_shimmer.dart';
import 'package:bookly_app/core/utils/shimmer_box.dart';
import 'package:bookly_app/features/home/manager/feature_books_cubit/feature_books_cubit.dart';
import 'package:bookly_app/features/home/view/widgets/feature_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


class FeatureListViewItemBuilder extends StatelessWidget {
  const FeatureListViewItemBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeatureBooksCubit, FeatureBooksState>(
      builder: (context, state) {
        switch (state) {
          case FeatureBooksInitial():
            return SizedBox();
          case FeatureBooksLoading():
            return SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.3,
              child: AppShimmer(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (context, index) => const Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: AspectRatio(
                      aspectRatio: 2.7 / 4,
                      child: ShimmerBox(radius: 16),
                    ),
                  ),
                ),
              ),
            );
          case FeatureBooksSuccess():
            return ListView.builder(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: InkWell(
                    onTap: () {
                      GoRouter.of(context).push(
                        AppStrings.detailsView,
                        extra: state.books[index],
                      );
                    },
                    child: FeatureItemListView(
                      width: 0.39,
                      wantIconPlay: true,
                      image:
                          state.books[index].volumeInfo!.imageLinks?.thumbnail ??
                          'https://cdn2.penguin.com.au/covers/original/9781302951757.jpg',
                    ),
                  ),
                );
              },
            );
          case FeatureBooksFailure():
            return Center(
              child: Text(
                state.errMessage,
                style: AppTextStyle.size18WhiteSemiBold,
              ),
            );
        }
      },
    );
  }
}





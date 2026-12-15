import 'package:bookly_app/core/constants/app_strings.dart';
import 'package:bookly_app/core/utils/newest_book_shimmer.dart';
import 'package:bookly_app/features/home/manager/newest_book_cubit/newest_book_cubit.dart';
import 'package:bookly_app/features/home/view/widgets/best_seller_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBookCubit, NewestBookState>(
      builder: (context, state) {
        switch (state) {
          case NewestBookInitial():
            return const SliverToBoxAdapter(child: Center(child: SizedBox()));
          case NewestBookLoading():
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: NewestBookItemShimmer(),
                ),
                childCount: 6,
              ),
            );
          case NewestBookSuccess():
            final books = state.books;
            return SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final book = books[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(context).push(AppStrings.detailsView , extra: book);
                    },
                    child: BestSellerItem(bookModel: book),
                  ),
                );
              }, childCount: books.length),
            );
          case NewestBookFailure():
            return const SliverToBoxAdapter(
              child: Center(child: Text('Something went wrong')),
            );
        }
      },
    );
  }
}


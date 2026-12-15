import 'package:bookly_app/features/details/view_model/cubit/details_book_cubit.dart';
import 'package:bookly_app/features/home/view/widgets/feature_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimillerListViewItemBooks extends StatelessWidget {
  const SimillerListViewItemBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailsBookCubit, DetailsBookState>(
      builder: (context, state) {
        switch (state) {
          case DetailsBookInitial():
            return const SizedBox();
          case DetailsBookLoading():
            return const Center(child: CircularProgressIndicator());
          case DetailsBookSuccess():
            final books = state.books;
            return SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.2,
              child: Padding(
                padding: const EdgeInsets.only(left: 30),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: FeatureItemListView(
                        image:
                            books[index].volumeInfo!.imageLinks?.thumbnail ?? '',
                        width: 0.3,
                        height: 0.1,
                        wantIconPlay: false,
                      ),
                    );
                  },
                ),
              ),
            );
          case DetailsBookError():
            return const Center(child: Text('Something went wrong'));
        }
      },
    );
  }
}

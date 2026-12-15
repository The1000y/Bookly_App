import 'package:bookly_app/core/constants/app_strings.dart';
import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:bookly_app/features/details/repos/details_repo.dart';
import 'package:bookly_app/features/details/view/details_view.dart';
import 'package:bookly_app/features/details/view_model/cubit/details_book_cubit.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:bookly_app/features/home/view/home_view.dart';
import 'package:bookly_app/features/search/view/seach_view.dart';
import 'package:bookly_app/features/splash/view/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRoutes {
  static final routers = GoRouter(
    routes: [
      GoRoute(
        path: AppStrings.splashView,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppStrings.homeView,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: AppStrings.detailsView,
        builder: (context, state) => BlocProvider(
          create: (context) => DetailsBookCubit(getIt.get<DetailsRepo>())..fetchRelatedBooks( (state.extra as BookModel).volumeInfo?.categories?[0] ?? ''),
          child: DetailsView(bookModel: state.extra as BookModel),
        ),
      ),
      GoRoute(
        path: AppStrings.searchView,
        builder: (context, state) => const SearchView(),
      ),
    ],
  );
}

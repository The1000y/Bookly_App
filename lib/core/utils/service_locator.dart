// Create a global instance (or use GetIt.instance)
import 'package:bookly_app/core/utils/api_services.dart';
import 'package:bookly_app/features/details/repos/details_repo.dart';
import 'package:bookly_app/features/details/repos/details_repo_impl.dart';
import 'package:bookly_app/features/home/data/repos/home_repo_imple.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerSingleton<ApiServices>(ApiServices(Dio()));
  getIt.registerSingleton<HomeRepoImple>(
    HomeRepoImple(getIt.get<ApiServices>()),
  );
  getIt.registerSingleton<DetailsRepo>(
    DetailsRepoImpl(getIt.get<ApiServices>()),
  );
}

import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppStrings {
  AppStrings._();
  static const String appSlogan = 'Get all Book for Free';
  static const String appFont = 'GT Sectra Fine';
  static const String defaultImage = 'https://cdn2.penguin.com.au/covers/original/9781302951757.jpg';
  static const String splashView = '/';
  static const String homeView = '/home';
  static const String detailsView = '/details';
  static const String searchView = '/search';
  static final apiKey = dotenv.get('key');
}

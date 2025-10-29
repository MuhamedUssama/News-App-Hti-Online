import 'package:flutter/cupertino.dart';
import 'package:news_app_hti_online/features/home/home.dart' show Home;
import 'package:news_app_hti_online/features/search/provider/search_provider.dart';
import 'package:news_app_hti_online/features/search/search_screen.dart';
import 'package:news_app_hti_online/features/splash/splash.dart';
import 'package:provider/provider.dart';

abstract class RoutesManager {
  static const String splash = '/splash';
  static const String home = '/home';
  static const String search = '/search';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const Splash(),
    home: (_) => const Home(),
    search: (_) => ChangeNotifierProvider(
      create: (context) => SearchProvider(),
      child: const SearchScreen(),
    ),
  };
}

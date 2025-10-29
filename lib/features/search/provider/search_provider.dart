import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app_hti_online/api/api_service.dart';
import 'package:news_app_hti_online/api/articles_response/Article.dart';

class SearchProvider extends ChangeNotifier {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  List<Article> articles = [];
  bool isLoading = false;
  String? errorMessage;
  bool paginationLoading = false;

  int page = 1;

  SearchProvider() {
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        bool isTop = scrollController.position.pixels == 0;
        if (!isTop && !paginationLoading) {
          log('in the bottom');
          page++;
          paginationLoading = true;
          notifyListeners();
          Future.delayed(const Duration(seconds: 3), () {
            search(searchController.text);
          });
        }
      }
    });
  }

  Future<void> search(String query) async {
    if (articles.isEmpty) {
      isLoading = true;
      notifyListeners();
    }

    var result = await ApiService.search(query: query, page: page);

    isLoading = false;
    paginationLoading = false;
    notifyListeners();

    result.fold(
      (error) {
        errorMessage = error;
      },
      (articlesList) {
        articles.addAll(articlesList);
      },
    );

    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}

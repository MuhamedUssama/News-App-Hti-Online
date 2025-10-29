import 'package:flutter/material.dart';
import 'package:news_app_hti_online/core/assets_manager.dart';
import 'package:news_app_hti_online/core/colors_manager.dart';
import 'package:news_app_hti_online/features/home/sources_view/article_item.dart';
import 'package:news_app_hti_online/features/search/provider/search_provider.dart';
import 'package:news_app_hti_online/features/search/widgets/search_text_field.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: SearchTextField(),
            ),
            Consumer<SearchProvider>(
              builder: (context, provider, child) {
                if (provider.articles.isEmpty) {
                  return Expanded(child: Image.asset(ImageAssets.newsLogo));
                }
                if (provider.isLoading) {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (provider.errorMessage != null) {
                  return Expanded(
                    child: Center(
                      child: Text(
                        provider.errorMessage!,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: ColorsManager.white,
                        ),
                      ),
                    ),
                  );
                }
                return Expanded(
                  child: ListView.separated(
                    controller: provider.scrollController,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    itemBuilder: (context, index) {
                      if (provider.paginationLoading &&
                          index == provider.articles.length) {
                        return const Padding(
                          padding: EdgeInsetsGeometry.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return ArticleITem(article: provider.articles[index]);
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 16);
                    },
                    itemCount:
                        provider.articles.length +
                        (provider.paginationLoading ? 1 : 0),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

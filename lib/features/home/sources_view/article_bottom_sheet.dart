import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app_hti_online/api/articles_response/Article.dart';
import 'package:news_app_hti_online/core/colors_manager.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleBottomSheet extends StatelessWidget {
  final Article article;

  const ArticleBottomSheet({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ColorsManager.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            spacing: 8,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(8),
                child: CachedNetworkImage(
                  height: 220.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  imageUrl: article.urlToImage ?? '',
                  errorWidget: (context, url, error) {
                    return const Center(child: Icon(Icons.error_outline));
                  },
                ),
              ),
              Text(
                article.description ?? '',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ColorsManager.black,
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  final Uri uri = Uri.parse(article.url ?? '');
                  await launchUrl(uri, mode: LaunchMode.inAppWebView);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.black,
                  foregroundColor: ColorsManager.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                  minimumSize: Size(double.infinity, 56.h),
                ),
                child: const Text(
                  'View Full Article',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

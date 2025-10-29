import 'package:flutter/material.dart';
import 'package:news_app_hti_online/core/colors_manager.dart';
import 'package:news_app_hti_online/features/search/provider/search_provider.dart';
import 'package:provider/provider.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      autocorrect: true,
      controller: context.read<SearchProvider>().searchController,
      cursorColor: ColorsManager.white,
      cursorRadius: Radius.circular(16),
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: ColorsManager.white,
      ),
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      onSubmitted: (query) {
        context.read<SearchProvider>().search(query);
      },
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: ColorsManager.white,
        ),
        prefixIcon: IconButton(
          onPressed: () {
            String query = context.read<SearchProvider>().searchController.text;
            context.read<SearchProvider>().search(query);
          },
          icon: const Icon(Icons.search),
        ),
        prefixIconColor: ColorsManager.white,
        suffixIcon: IconButton(
          onPressed: () {
            context.read<SearchProvider>().searchController.clear();
          },
          icon: const Icon(Icons.close),
        ),
        suffixIconColor: ColorsManager.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorsManager.white, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorsManager.white, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorsManager.white, width: 1),
        ),
      ),
    );
  }
}

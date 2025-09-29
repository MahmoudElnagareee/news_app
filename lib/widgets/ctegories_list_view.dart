import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
   const CategoriesListView({
    super.key,
  });

  final List<CategoryModel> cattegories = const
  [
    CategoryModel(imageAssetUrl: 'assets/business.avif', catergoryName: 'Business'),
    CategoryModel(imageAssetUrl: 'assets/entertaiment.avif', catergoryName: 'Entertainment'),
    CategoryModel(imageAssetUrl: 'assets/general.avif', catergoryName: 'General'),
    CategoryModel(imageAssetUrl: 'assets/health.avif', catergoryName: 'Health'),
    CategoryModel(imageAssetUrl: 'assets/science.avif', catergoryName: 'Science'),
    CategoryModel(imageAssetUrl: 'assets/sports.avif', catergoryName: 'Sports'),
    CategoryModel(imageAssetUrl: 'assets/technology.jpeg', catergoryName: 'Technology'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cattegories.length,
        itemBuilder: (context, index) {
          return CategoryCard(
            category: cattegories[index],
          );
        },
      ),
    );
  }
}

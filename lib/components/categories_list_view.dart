import 'package:flutter/material.dart';
import '../models/category_model.dart';
import 'category_card.dart';


class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  final List<CategoryModel> categories = const[

    CategoryModel(categoryName: 'Technology', imageUrl: 'assets/technology.jpeg'),
    CategoryModel(categoryName: 'Business', imageUrl: 'assets/business.avif'),
    CategoryModel(categoryName: 'Entertainment', imageUrl: 'assets/entertaiment.avif'),
    CategoryModel(categoryName: 'General', imageUrl: 'assets/general.avif'),
    CategoryModel(categoryName: 'Health', imageUrl: 'assets/health.avif'),
    CategoryModel(categoryName: 'Science', imageUrl: 'assets/science.avif'),
    CategoryModel(categoryName: 'Sports', imageUrl: 'assets/sports.avif'),

  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(category: categories[index]);
          }),
    );
  }
}

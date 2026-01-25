import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../views/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});

final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: () {

        Navigator.of(context).push(MaterialPageRoute(builder: (context) {
          return CategoryView(category: category.categoryName);
        })
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width: 200,
        height: 125,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(category.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Text(
            category.categoryName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

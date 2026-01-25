import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/news_service.dart';
import 'news_tile.dart';



class NewsListView extends StatelessWidget {
  const NewsListView({super.key, required this.newsArticles});

  final List<ArticleModel> newsArticles;


  @override
  Widget build(BuildContext context) {
    return SliverList(
            delegate: SliverChildBuilderDelegate(
              childCount: newsArticles.length,
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: NewsTile(article: newsArticles[index]),
                );
              },
            ),
          );
  }



}

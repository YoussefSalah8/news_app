import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../services/news_service.dart';
import 'news_list_view.dart';



class NewsListViewBuilder  extends StatelessWidget {
  const NewsListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(

        future: NewsService(dio: Dio()).getNews(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return NewsListView(newsArticles: snapshot.data!);
          } else if (snapshot.hasError) {
            return const Center(
                child: SliverFillRemaining(
                  child: Center(
                    child: Text('No news found'),
                  ),
                )
            );
          } else {
            return const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        }
    );
  }
}

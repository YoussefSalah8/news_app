import 'package:dio/dio.dart';
import '../models/article_model.dart';

class NewsService {
  final Dio dio;

  const NewsService({required this.dio});

  Future<List<ArticleModel>> getNews() async {
    try{
      Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=2111e2a42e174b8187730f84f94d6582&category=general');
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData['articles'];
      List<ArticleModel> newsArticles = [];

      for (var article in articles) {
      ArticleModel newsArticle = ArticleModel(

      title: article['title'],
      image: article['urlToImage'],
      subTitle: article['description'],
      );
      newsArticles.add(newsArticle);
      }

      return newsArticles;
    } catch (e) {
      return [];
    }

  }

}




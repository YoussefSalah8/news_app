import 'package:dio/dio.dart';
import '../models/article_model.dart';

class NewsService {
  final Dio dio;

  const NewsService({required this.dio});

  Future<List<ArticleModel>> getTopHeadlines({required String category}) async {
    try{
      Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=2111e2a42e174b8187730f84f94d6582&category=$category');
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData['articles'];
      List<ArticleModel> newsArticles = [];

      for (var article in articles) {
      ArticleModel newsArticle = ArticleModel.fromJson(article);
      newsArticles.add(newsArticle);
      }

      return newsArticles;
    } catch (e) {
      return [];
    }

  }

}




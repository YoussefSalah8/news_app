class ArticleModel {
   final String title;
   final String? image;
   final String? subTitle;
  //final Source? source;

   ArticleModel({
     required this.title,
     this.image,
     this.subTitle,
     //this.source,
  });

   factory ArticleModel.fromJson(Map<String, dynamic> json){
     return ArticleModel(
       title: json['title'],
       image: json['urlToImage'],
       subTitle: json['description'],
     );

   }
}



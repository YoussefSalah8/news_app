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
}

class Source {
  final String id;
  final String name;

  const Source({required this.id, required this.name});
}

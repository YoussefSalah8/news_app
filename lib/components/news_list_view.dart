import 'package:flutter/material.dart';
import 'news_tile.dart';

class NewsListView extends StatelessWidget {
  const NewsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(

        delegate: SliverChildBuilderDelegate(childCount: 8, (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: const NewsTile(),
          );
        }));
  }
}

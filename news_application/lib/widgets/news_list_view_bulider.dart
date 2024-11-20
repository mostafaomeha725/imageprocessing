import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_application/models/article_model.dart';
import 'package:news_application/services/news_service.dart';
import 'package:news_application/widgets/news_list_view.dart';

class NewsListViewbulider extends StatefulWidget {
  const NewsListViewbulider({super.key, required this.category});
  final String category;
  @override
  State<NewsListViewbulider> createState() => _NewsListViewbuliderState();
}

class _NewsListViewbuliderState extends State<NewsListViewbulider> {
  var future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = NewsService(Dio()).getTopHeadlines(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return NewsListView(articles: snapshot.data!);
          } else if (snapshot.hasError) {
            return const SliverToBoxAdapter(
              child: Text('opps there was an erorr, try later'),
            );
          } else {
            return const SliverToBoxAdapter(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        });
  }
}

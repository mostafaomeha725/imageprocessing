import 'package:flutter/material.dart';
import 'package:news_application/models/article_model.dart';

class NewStile extends StatelessWidget {
  const NewStile({super.key, required this.articleModel});
  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Image.network(
            articleModel.urlToImage ??
                'https://vid.alarabiya.net/images/2017/09/02/7528342b-96fe-4e4f-b173-51fb4a649f32/7528342b-96fe-4e4f-b173-51fb4a649f32.jpg',
            height: 200,
            width: double.infinity,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          articleModel.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          articleModel.description ?? 'no description',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey, fontSize: 14),
        )
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/ui/detail/components/post_detail_body.dart';

class PostDetailPage extends StatelessWidget {
  int postId;
  PostDetailPage(this.postId);
  // const PostDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: Colors.grey,
        title: const Text(
          "blog",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: PostDetailBody(postId),
    );
  }
}

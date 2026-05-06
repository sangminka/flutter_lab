import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/ui/update/components/post_update_body.dart';
import 'package:flutter_blog_mock/ui/write/components/post_write_body.dart';

class PostUpdatePage extends StatelessWidget {
  int postId;
  PostUpdatePage(this.postId);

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
      body: PostUpdateBody(postId),
    );
  }
}

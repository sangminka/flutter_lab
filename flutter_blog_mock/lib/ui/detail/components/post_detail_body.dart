import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/core/routes.dart';
import 'package:flutter_blog_mock/ui/detail/post_detail_vm.dart';
import 'package:flutter_blog_mock/ui/list/post_vm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostDetailBody extends ConsumerWidget {
  int postId;
  PostDetailBody(this.postId);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(postDetailProvider(postId));
    final listModel = ref.read(postListProvider.notifier);

    if (model == null) {
      return Center(child: const CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                model.post.title,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Routes.postUpdate,
                    arguments: model.post.id,
                  );
                },
              ),
              SizedBox(width: 20),
              IconButton(
                icon: Icon(Icons.delete),
                onPressed: () {
                  listModel.deletePost(model.post.id);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Text(model.post.content),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/core/routes.dart';
import 'package:flutter_blog_mock/data/post.dart';
import 'package:flutter_blog_mock/ui/list/post_vm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostListBody extends ConsumerWidget {
  const PostListBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    PostListModel? model = ref.watch(postListProvider); // 창고 생성중

    if (model == null) {
      return const Center(child: CircularProgressIndicator());
    }

    List<Post> posts = model.posts;

    return Padding(
      // 그림 그려짐
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.separated(
        itemCount: posts.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final post = posts[index];

          return ListTile(
            leading: Text("${post.id}"),
            title: Text(post.title),
            subtitle: Text(post.content),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.postDetail,
                arguments: post.id,
              );
            },
          );
        },
      ),
    );
  }
}

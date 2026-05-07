import 'package:flutter/material.dart';
import 'package:flutter_dio_app/home_vm.dart';
import 'package:flutter_dio_app/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 창고 생성성
    // 싱글톤으로 관리됨
    HomeModel? model = ref.watch(homeProvider);

    if (model == null) {
      return Center(child: CircularProgressIndicator());
    }

    List<Post> posts = model.posts;
    return Scaffold(
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text("${posts[index].id}"),
            title: Text(
              "${posts[index].title}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              "${posts[index].body}",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
    );
  }
}

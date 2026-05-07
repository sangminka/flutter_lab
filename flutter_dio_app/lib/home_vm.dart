import 'package:flutter_dio_app/post.dart';
import 'package:flutter_dio_app/post_repo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeModel {
  List<Post> posts;

  HomeModel(this.posts);
}

// 창고
class HomeVM extends Notifier<HomeModel?> {
  final repo = PostRepo();

  @override
  HomeModel? build() {
    init();
    return null;
  }

  Future<void> init() async {
    List<dynamic> list = await repo.getPostsList();
    List<Post> posts = list.map((e) => Post.fromMap(e)).toList();
    state = HomeModel(posts);
  }
}

// NotifierProvider 행위을 리턴 값을 저장?
final homeProvider = NotifierProvider<HomeVM, HomeModel?>(
  () {
    return HomeVM();
  },
);

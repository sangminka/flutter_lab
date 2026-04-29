import 'package:flutter_blog_mock/data/post.dart';
import 'package:flutter_blog_mock/data/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. 창고 데이터 타입
class PostListModel {
  List<Post> posts;

  PostListModel(this.posts);
}

// 2. 창고

class PostListVM extends Notifier<PostListModel?> {
  PostRepository repo = PostRepository();
  @override
  PostListModel? build() {
    fetchPosts(); // 2초
    return null;
  }

  void fetchPosts() async {
    List<Post> posts = await repo.findall();

    state = PostListModel(posts);
  }
}

// 3. 창고 관리자 (화면에서 watch, read)
final postListProvider = NotifierProvider<PostListVM, PostListModel?>(() {
  print("이거는 watch 혹은 read 할떄 실행됨");
  return PostListVM();
});

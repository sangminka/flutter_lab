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
    fetchPosts();
    return null;
  }

  void fetchPosts() async {
    List<Post> posts = await repo.findall();
    state = PostListModel(posts);
  }

  Future<void> deletePost(int id) async {
    // 레포 데이터 삭제
    PostListModel? prevModel = state;
    state = null;
    await repo.deleteById(id);

    List<Post> newPosts = [...?prevModel?.posts];
    newPosts.removeWhere((post) => post.id == id);
    state = PostListModel(newPosts);
  }

  Future<void> savePost(String title, String content) async {
    PostListModel? prevModel = state;
    state = null;

    Post post = await repo.save(title, content);

    List<Post> newPosts = [...?prevModel?.posts, post];
    PostListModel nextModel = PostListModel(newPosts);
    state = nextModel;
  }
}

// 3. 창고 관리자 (화면에서 watch, read)
final postListProvider = NotifierProvider<PostListVM, PostListModel?>(() {
  return PostListVM();
});

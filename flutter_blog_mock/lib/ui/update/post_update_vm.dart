import 'package:flutter_blog_mock/data/post.dart';
import 'package:flutter_blog_mock/data/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 데이터 설정
class PostUpdateModel {
  Post post;
  PostUpdateModel(this.post);
}

class PostUpdateVm extends Notifier<PostUpdateModel?> {
  PostRepository repo = PostRepository();
  PostUpdateVm(this.id);
  final int id;

  @override
  PostUpdateModel? build() {
    // 비동기 초기 데이터 로딩은 fire-and-forget으로 호출
    fetchPost();
    // 처음에는 null(로딩 상태)
    return null;
  }

  void fetchPost() async {
    Post post = await repo.findById(id);
    state = PostUpdateModel(post);
  }

  Future<void> updatePost(int id, String title, String content) async {
    await repo.updateById(id, title, content);
  }
}

final postUpdateProvider = NotifierProvider.autoDispose
    .family<PostUpdateVm, PostUpdateModel?, int>((int id) {
      return PostUpdateVm(id);
    });

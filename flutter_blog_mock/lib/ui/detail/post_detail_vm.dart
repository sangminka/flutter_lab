// 1. 창고 데이터 (State)
//    Post를 그대로 노출해도 되지만, 화면 표시용으로 createdAt/updatedAt을
//    포맷팅하기 위해 별도의 Model을 둔다 (View Model 변환 계층).
import 'package:flutter_blog_mock/data/post.dart';
import 'package:flutter_blog_mock/data/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostDetailModel {
  Post post;
  PostDetailModel(this.post);
}

class PostDetailVM extends Notifier<PostDetailModel?> {
  PostRepository repo = PostRepository();

  PostDetailVM(this.id);
  final int id;

  @override
  PostDetailModel? build() {
    // 비동기 초기 데이터 로딩은 fire-and-forget으로 호출
    fetchPost();
    // 처음에는 null(로딩 상태)
    return null;
  }

  void fetchPost() async {
    Post post = await repo.findById(id);
    state = PostDetailModel(post);
  }
}

// 3. 창고 관리자 (Provider) - autoDispose + family
final postDetailProvider = NotifierProvider.autoDispose
    .family<PostDetailVM, PostDetailModel?, int>((int id) {
      return PostDetailVM(id);
    });

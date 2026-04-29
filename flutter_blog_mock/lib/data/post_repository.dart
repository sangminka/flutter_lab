// SRP : 통신신
import 'package:flutter_blog_mock/data/db.dart';
import 'package:flutter_blog_mock/data/post.dart';

class PostRepository {
  // 1. GET -> 전체 /posts
  Future<List<Post>> findall() async {
    await Future.delayed(Duration(seconds: 2));

    return fakePosts;
  }

  // 2. GET -> 한개 /posts/{id}
  void findById(int id) {}

  // 3. post -> 저장 /posts
  void save(String title, String content) {}

  // 4. delete -> 삭제 /posts/{id}
  void deleteById(int id) {}

  // 5. put -> 수정 /posts/{id} --- 도전 문제
  void updateById(int id, String title, String content) {}
}

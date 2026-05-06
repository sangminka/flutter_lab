// SRP : 통신신
import 'package:flutter_blog_mock/data/db.dart';
import 'package:flutter_blog_mock/data/post.dart';

class PostRepository {
  // 1. GET -> 전체 /posts
  Future<List<Post>> findall() async {
    await Future.delayed(Duration(seconds: 2));

    final copyPosts = List<Post>.of(fakePosts);

    return copyPosts;
  }

  // 2. GET -> 한개 /posts/{id}
  Future<Post> findById(int id) async {
    await Future.delayed(Duration(seconds: 2));
    final copyPosts = List<Post>.of(fakePosts);
    return copyPosts.firstWhere((p) => p.id == id);
  }

  // 3. post -> 저장 /posts
  Future<Post> save(String title, String content) async {
    await Future.delayed(Duration(seconds: 2));
    // 1. 서버에(DB) 동기화
    int id = ++idCounter;
    Post post = Post(id: id, title: title, content: content);
    fakePosts.add(post);
    // 2. 리턴

    return post;
  }

  // 4. delete -> 삭제 /posts/{id}
  Future<void> deleteById(int id) async {
    await Future.delayed(Duration(seconds: 2));
    fakePosts.removeWhere((post) => post.id == id);
  }

  // 5. put -> 수정 /posts/{id} --- 도전 문제
  Future<void> updateById(int id, String title, String content) async {
    await Future.delayed(Duration(seconds: 2));

    fakePosts.firstWhere((post) => post.id == id).title = title;
    fakePosts.firstWhere((post) => post.id == id).content = content;
  }
}

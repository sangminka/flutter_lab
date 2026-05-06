import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dio_app/post.dart';

void main() {
  test('creates a post from map data', () {
    final post = Post.fromMap({
      'id': 1,
      'title': 'title',
      'body': 'body',
      'userId': 10,
    });

    expect(post.id, 1);
    expect(post.title, 'title');
    expect(post.body, 'body');
    expect(post.userId, 10);
  });
}

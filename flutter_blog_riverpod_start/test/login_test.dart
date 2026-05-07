import 'package:flutter_blog/data/repository/user_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('provides a singleton user repository', () {
    expect(UserRepository.instance, same(UserRepository.instance));
  });
}

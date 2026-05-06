import 'package:dio/dio.dart';

class PostRepo {
  final dio = Dio();
  Future<List<dynamic>> getPostsList() async {
    final response = await dio.get(
      "https://jsonplaceholder.typicode.com/posts",
    );

    return response.data;
  }
}

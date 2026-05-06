import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/core/routes.dart';
import 'package:flutter_blog_mock/ui/detail/post_detail_page.dart';
import 'package:flutter_blog_mock/ui/list/post_list_page.dart';
import 'package:flutter_blog_mock/ui/update/post_update_page.dart';
import 'package:flutter_blog_mock/ui/write/post_write_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blog Mock',
      initialRoute: Routes.postList,
      onGenerateRoute: (settings) {
        final routeName = settings.name; // 1. /, 2. /write 3. detail
        if (routeName == Routes.postList) {
          return MaterialPageRoute(builder: (context) => PostListPage());
        } else if (routeName == Routes.postWrite) {
          return MaterialPageRoute(builder: (context) => PostWritePage());
        } else if (routeName == Routes.postDetail) {
          final postId = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => PostDetailPage(postId),
          );
        } else if (routeName == Routes.postUpdate) {
          final postId = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => PostUpdatePage(postId),
          );
        }
      },
      // routes: {
      //   Routes.postList: (context) => const PostListPage(),
      //   Routes.postDetail: (context) => const PostDetailPage(),
      //   Routes.postWrite: (context) => const PostWritePage(),
      // },
    );
  }
}

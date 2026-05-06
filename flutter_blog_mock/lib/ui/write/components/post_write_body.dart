import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/ui/list/post_vm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostWriteBody extends ConsumerStatefulWidget {
  const PostWriteBody({super.key});

  @override
  ConsumerState<PostWriteBody> createState() => _PostWriteBodyState();
}

class _PostWriteBodyState extends ConsumerState<PostWriteBody> {
  final title = TextEditingController();
  final content = TextEditingController();

  // @override
  // void dispose() {
  //   title.dispose();
  //   content.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    PostListVM vm = ref.read(postListProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: ListView(
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "제목을 입력하세요",
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: content,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "내용을 입력하세요",
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      vm.savePost(title.text, content.text);
                      Navigator.pop(context);
                    },
                    child: const Text("글 작성하기"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

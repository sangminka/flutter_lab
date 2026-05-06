import 'package:flutter/material.dart';
import 'package:flutter_blog_mock/ui/detail/post_detail_vm.dart';
import 'package:flutter_blog_mock/ui/list/post_vm.dart';
import 'package:flutter_blog_mock/ui/update/post_update_vm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostUpdateBody extends ConsumerStatefulWidget {
  int postId;
  PostUpdateBody(this.postId);

  @override
  ConsumerState<PostUpdateBody> createState() => _PostUpdeteBodyState();
}

class _PostUpdeteBodyState extends ConsumerState<PostUpdateBody> {
  final title = TextEditingController();
  final content = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final model = ref.watch(postUpdateProvider(widget.postId));
    final updateVM = ref.read(postUpdateProvider(widget.postId).notifier);

    if (model == null) {
      return const Center(child: CircularProgressIndicator());
    }
    title.text = model.post.title;
    content.text = model.post.content;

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
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: content,
                  maxLines: 8,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      updateVM.updatePost(
                        widget.postId,
                        title.text,
                        content.text,
                      );
                      Navigator.pop(context);
                    },
                    child: const Text("글 수정하기"),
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

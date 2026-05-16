import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/post_provider.dart';

class PostsPage extends ConsumerWidget {

  const PostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final postsState =
        ref.watch(postsProvider);

    return Scaffold(

      appBar: AppBar(
        title: const Text('Posts API'),
      ),

      body: postsState.when(

        data: (posts) {

          return ListView.builder(
            itemCount: posts.length,

            itemBuilder: (context, index) {

              final post = posts[index];

              return ListTile(
                title: Text(post.title),
                subtitle: Text(post.body),
              );
            },
          );
        },

        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (e, _) => Center(
          child: Text(e.toString()),
        ),
      ),
    );
  }
}
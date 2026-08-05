import 'package:expense_tracker/utils/utils.dart';
import 'package:expense_tracker/widget/round_button.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  final postController = TextEditingController();
  bool loading = false;
  final dataBaseRef = FirebaseDatabase.instance.ref('Post');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Post'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Optionally handle action or leave empty
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal:20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            TextFormField(
              maxLines: 5,
              controller: postController,
              decoration: const InputDecoration(
                hintText: 'What is in your mind?',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            RoundButton(
              title: 'Add Post',
              onTap: () {
                setState(() {
                  loading = true;
                });

                dataBaseRef.child(DateTime.now().millisecondsSinceEpoch.toString()).set({
                  'title': postController.text.toString(),
                  'id': DateTime.now().millisecondsSinceEpoch.toString(),
                }).then((value){
                  Utils().toastMessage('Post Added');
                  setState(() {
                    loading = false;
                  });
                }).onError((error, stackTrace){
                  Utils().toastMessage(error.toString());
                  setState(() {
                    loading = false;
                  });
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
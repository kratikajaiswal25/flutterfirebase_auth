import 'package:expense_tracker/ui/auth/login_screen.dart';
import 'package:expense_tracker/ui/auth/posts/add_post.dart';
import 'package:expense_tracker/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final auth = FirebaseAuth.instance;
  final ref=FirebaseDatabase.instance.ref('Post');
  @override
  void initState() {
    super.initState();
    
  }

  get snapshot => null;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Screen'),
      
       actions:[ IconButton(
        onPressed: (){auth.signOut().then((value)
        {Navigator.push(context, 
        MaterialPageRoute(builder: (context) => const LoginScreen()));
        }).onError((error,stackTrace){
          Utils().toastMessage(error.toString());
        });},
        icon: const Icon(Icons.logout),),
        SizedBox(width: 10,),]
      
      ),
      body: Column(
        children: [
          Expanded(
            child:StreamBuilder(
              stream: ref.onValue,
            builder: (context,AsyncSnapshot<DatabaseEvent> snapshot)
           {
            
            if(!snapshot.hasData){
                 return CircularProgressIndicator();
           }
           else{
             Map<dynamic,dynamic> map = snapshot.data!.snapshot.value as dynamic;
             List<dynamic> list = [];
              list.clear();
              list = map.values.toList();
            return ListView.builder(
              itemCount: snapshot.data!.snapshot.children.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(list[index]['title'].toString()),
                  subtitle: Text(list[index]['id'].toString()),
                );
              },
            );
           }
            
            
            return ListView.builder(
              itemCount: snapshot.data!.snapshot.children.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(snapshot.data!.snapshot.children.elementAt(index).child('title').value.toString()),

                );
              },
            );
           })),
          Expanded(
            child: FirebaseAnimatedList(
              query: ref,
              defaultChild: const Text('Loading'),
              itemBuilder: (context, snapshot, animation, index) {
                return ListTile(
                  title: Text(snapshot.child('title').value.toString()),
                  subtitle: Text(snapshot.child('id').value.toString()),
                );
              },
            ),
          ),
          FirebaseAnimatedList(
            query: ref,
            defaultChild: const Text('Loading'),
            itemBuilder: (context, snapshot, animation, index) {
              return ListTile(
                title: Text(snapshot.child('title').value.toString()),
                subtitle: Text(snapshot.child('id').value.toString()),
              );
            },
          ),
        ],
      ),
       floatingActionButton: FloatingActionButton(
        onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddPost()),
            );
          },
        child: const Icon(Icons.add),
      ),
    );
  }}

extension on Object {
  get snapshot => null;
}

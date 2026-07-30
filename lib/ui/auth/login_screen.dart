import 'package:expense_tracker/ui/auth/posts/post_screen.dart';
import 'package:expense_tracker/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/ui/auth/signup_screen.dart';
import 'package:expense_tracker/widget/round_button.dart';
import 'package:flutter/services.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _auth = FirebaseAuth.instance;
  @override

  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
  void login()  {
    setState(() {
      loading = true;
    });
   _auth.signInWithEmailAndPassword(
      email: emailController.text.toString(),
      password: passwordController.text.toString()

    ).then((value) {
     Utils().toastMessage(value.user!.email.toString());
    Navigator.push(context, MaterialPageRoute(builder: (context)=>const PostScreen()));
    setState(() {
      loading = false;
    });
    }).onError((error, stackTrace) {
      debugPrint(error.toString());
     Utils().toastMessage(error.toString());
     setState(() {
       loading = false;
     });
    });
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop(); // Exit the app
        return true; // Prevent back navigation
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Login Screen'),
        ),
        body: Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key:_formKey,
              child:Column(children: [
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller:emailController,
                  decoration: const InputDecoration(
                hintText: 'Email',
                helperText: 'Enter your email',
                prefixIcon: Icon(Icons.alternate_email),
              ),
              validator: (value){
                if(value!.isEmpty){
                  return 'Please enter email';
                }
                return null;
              }
              ),
              const SizedBox(height: 10,),
              TextFormField(
                keyboardType: TextInputType.text,
                  controller:passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                hintText: 'Password',
                helperText: 'Enter your password',
                prefixIcon: Icon(Icons.lock_open),
              ),
              validator: (value){
                if(value!.isEmpty){
                  return 'Please enter password';
                }
                return null;
              }
              ),
              ],)),
               SizedBox(height: 50,),
            RoundButton(title: 'Login',
            loading: loading,
            onTap:(){
              if(_formKey.currentState!.validate()){
               login();
              }
            }),
            const SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?"),
                TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>const SignupScreen()));
                }, child: const Text('Sign Up'))
              ],
            )
          ],
        ),),
      ),
    );
  }
}
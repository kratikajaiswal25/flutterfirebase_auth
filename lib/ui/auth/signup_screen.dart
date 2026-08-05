import 'package:expense_tracker/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/ui/auth/login_screen.dart';
import 'package:expense_tracker/widget/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool loading = false;

  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
    
        title: const Text('Signup '),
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
          RoundButton(title: 'Sign up',
          loading: loading,
          onTap:(){
            if(_formKey.currentState!.validate()){
              setState(() {
                loading = true;
              });
              _auth.createUserWithEmailAndPassword(
                email: emailController.text.toString(),
                password: passwordController.text.toString()
              ).then((value){
                 setState(() {
                loading = false ;
              });
               
              }).onError((error, stackTrace){
                Utils().toastMessage(error.toString());
                 setState(() {
                loading = false ;
              });
              });
            
            }
          }),
          const SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account?"),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const LoginScreen()));
              }, child:  Text('Login'))
             
            ],
          )
        ],
      ),),
    );
  }
}
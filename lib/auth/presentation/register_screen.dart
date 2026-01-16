import 'package:flutter/material.dart';
import 'package:my_flutter_app/auth/data/auth_service.dart';

class RegisterScreen extends StatefulWidget {
   RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authService = AuthService();


  void register()async{
    try {
      await authService.signUp(emailController.text.trim(), passwordController.text.trim());
      Navigator.pop(context);
    } catch (e) {
    print(' ');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Register')),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration:  InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration:  InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
             SizedBox(height: 20),
            ElevatedButton(onPressed: register, child:  Text('Register')),
          ],
        ),
      ),
    );
  }
}

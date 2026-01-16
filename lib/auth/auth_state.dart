// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:my_flutter_app/auth/presentation/login_screen.dart';
// import 'package:my_flutter_app/home/home_screen.dart';

// class AuthState extends StatelessWidget {
//   const AuthState({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot) {
//       if(snapshot.connectionState == ConnectionState.waiting){
//         return Scaffold(
//           body: Center(child: CircularProgressIndicator(),),
//         );
//       }
//       if (snapshot.hasData) {
//         return HomeScreen();
//       }else{
//         return LoginScreen();
//       }
//     },);
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_app/auth/presentation/login_screen.dart';
import 'package:my_flutter_app/home/home_screen.dart';

class AuthState extends StatelessWidget {
  const AuthState({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot) {
      if (snapshot.connectionState ==ConnectionState.waiting) {
        return Scaffold(
          body: Center(child: CircularProgressIndicator(),),

        );
      }
      if (snapshot.hasData) {
        return HomeScreen();
      }else{
        return LoginScreen();
      }
    },);
  }
}
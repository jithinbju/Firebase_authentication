import 'package:flutter/material.dart';
import 'package:my_flutter_app/auth/data/auth_service.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title:  Text('Home'),
        actions: [
          IconButton(
            icon:  Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
            },
          )
        ],
      ),
      body: Center(
        child: Text(
          // 'Logged in as: ${authService.currentUser?.email}',
          "Logged in as: ${authService.currentUser?.email}"
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_login_app/components/logo.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            SizedBox(height: xlarge_gap,)
            Logo("Login")],
        ),
      ),
    );
  }
}

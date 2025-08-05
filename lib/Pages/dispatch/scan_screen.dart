import 'package:gou/Services/auth_service.dart';
import 'package:gou/constants.dart';
// import 'package:gou/constants.dart';
import 'package:flutter/material.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    // final currentEmail = authService.getCurrentUser();
    Size size = MediaQuery.of(context).size;
    Constants _constants = Constants(); 
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [],
            ),
          )
        ]
      ),
    );
  }
}
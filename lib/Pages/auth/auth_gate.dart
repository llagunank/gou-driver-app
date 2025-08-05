import 'package:gou/Pages/auth/login_screen.dart';
import 'package:gou/Pages/auth/signin_page.dart';
import 'package:gou/Pages/home/home_scree.dart';
import 'package:flutter/material.dart';
import 'package:gou/Pages/map/map_driver_screen.dart';
import 'package:gou/Pages/map/map_location_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // Listen to auth state changes
      stream: Supabase.instance.client.auth.onAuthStateChange,

      // Build appropriate page based on auth state
      builder: (context, snapshot) {
        // Loading...
        if(snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(),)
          );
        }

        // Check if there is a valid sessison currntly
        final session = snapshot.hasData ? snapshot.data!.session : null;
        
        if(session != null) {
          return HomeScreen();
        } else {
          return LoginScreen();
          // return SignIn();
        }
      }
    );
  }
}
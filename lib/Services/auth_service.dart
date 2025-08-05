import 'dart:typed_data';

import 'package:gou/Pages/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<String?> signup(String name, String firstName, String lastName, String identification, String phone, String email, String password) async {
    try {
      final response = await supabase.auth.signUp(password: password, email: email);

      final user = response.user;
      if(user != null) {
        // Adiciono el chofer
        await supabase.from('drivers').insert({
          'user_id': user.id,
          'name': name,
          'first_name': firstName,
          'last_name': lastName,
          'identification': identification,
          'phone': phone,
          // 'created_at': DateTime.now().toIso8601String(),
        });
        return null;
      }
      return "An unknow error occurred";
    } on AuthException catch(e) {
      return e.message; 
    } 
    catch(e) {
      return "Error:$e";
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(password: password, email: email);

      if(response.user != null) {
        return null;
      }
      return "Invalid email or password";
    } on AuthException catch(e) {
      return e.message; 
    } 
    catch(e) {
      return "Error:$e";
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      await supabase.auth.signOut();

      if(!context.mounted) return;
      Navigator.of(
        context
      ).pushReplacement(MaterialPageRoute(builder: (_) => LoginScreen()));
    } 
    catch(e) {
      print("Logout error: $e");
    }
  }

  String? getCurrentUser() {
    final session = supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  }

  Future<String?> uploadEvidence(String fileName, Uint8List bytes, String order) async {
    final storage = Supabase.instance.client.storage;
    
    try {
      final response = await supabase.storage
        .from('incident') // Asegúrate de que el bucket exista y no sea público
        .uploadBinary(
          '$order/$fileName',
          bytes,
          fileOptions: const FileOptions(
            upsert: true,
            contentType: 'image/jpeg',
          ),
        );

      final urlResponse = await supabase.storage
        .from('incident')
        .createSignedUrl('$order/$fileName', 60 * 60); // URL válida 1h
      
      return urlResponse;
    } catch (e) {
      print('Error subiendo: $e');
      return null;
    }
  }
}
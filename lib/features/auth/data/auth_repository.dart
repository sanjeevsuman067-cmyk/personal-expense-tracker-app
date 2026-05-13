import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../domain/models/user_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository());

class AuthRepository {
  static const String _usersBoxName = 'users';
  static const String _sessionKey = 'current_user_id';

  Future<Box<UserModel>> _getUsersBox() async {
    if (Hive.isBoxOpen(_usersBoxName)) {
      return Hive.box<UserModel>(_usersBoxName);
    }
    return await Hive.openBox<UserModel>(_usersBoxName);
  }

  String _hashPin(String pin) {
    final bytes = utf8.encode(pin);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<UserModel> registerUser(String name, String email, String pin) async {
    final box = await _getUsersBox();
    
    // Check if email already exists
    final existingUser = box.values.where((u) => u.email == email).firstOrNull;
    if (existingUser != null) {
      throw Exception('User with this email already exists.');
    }

    final id = const Uuid().v4();
    final hashedPin = _hashPin(pin);
    
    final newUser = UserModel(
      id: id,
      name: name,
      email: email,
      hashedPin: hashedPin,
    );

    await box.put(id, newUser);
    await _saveSession(id);
    return newUser;
  }

  Future<UserModel> loginUser(String email, String pin) async {
    final box = await _getUsersBox();
    final hashedPin = _hashPin(pin);
    
    final user = box.values.where((u) => u.email == email && u.hashedPin == hashedPin).firstOrNull;
    
    if (user == null) {
      throw Exception('Invalid email or PIN.');
    }

    await _saveSession(user.id);
    return user;
  }

  Future<void> _saveSession(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, userId);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_sessionKey);
    
    if (userId == null) return null;

    final box = await _getUsersBox();
    return box.get(userId);
  }
}

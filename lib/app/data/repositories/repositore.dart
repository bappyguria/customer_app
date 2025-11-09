import 'dart:convert';
import 'package:customer_app/app/data/constants/urls.dart';
import 'package:customer_app/app/data/models/login_response.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  //////////////// Login ///////////////
  Future<LoginResponse> login(String userName, String password) async {
    final url =
        '${Urls.baseUrl}LogIn?UserName=$userName&Password=$password&ComId=1';
    print('Login URl : $url');
    final response = await http.get(Uri.parse(url));
    final decodeData = jsonDecode(response.body);

    if (response.statusCode == 200) {
      print("Login Response Data $decodeData");
      final Map<String, dynamic> data = decodeData;
      final loginResponse = LoginResponse.fromJson(data);
      final box = Hive.box('userBox');
      await box.put('loginResponse', loginResponse.toJson());
      await box.put('token', loginResponse.token);
      return loginResponse;
    } else {
      throw Exception('Login failed with status ${decodeData.statusCode}');
    }
  }

  //////////// Profile Data Loded /////////
  Future<LoginResponse?> getProfile() async {
    var box = Hive.box('userBox');
    final d = box.get('loginResponse');
    print("Hive Data $d");
    if (d != null) {
      final data = LoginResponse.fromJson(Map<String, dynamic>.from(d));
      return data;
    }

    return null;
  }

  ////////// Logout User ////////////////
  Future<void> logout() async {
    final box = Hive.box('userBox');
    await box.clear();
  }
}

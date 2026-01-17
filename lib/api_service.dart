import 'dart:convert';

import 'package:w3_18_kamontherp/user_model.dart';
import 'package:http/http.dart' as http;
class ApiService{

  static Future<List<User>> fetchUser() async{
    final response = await http.get(Uri.parse("https://696457cee8ce952ce1f16e94.mockapi.io/user"));

    if(response.statusCode ==200){
      final List data = jsonDecode(response.body);
      return data.map((e)=>User.fromJson(e)).toList();
    }else{
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }
}
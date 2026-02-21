import 'dart:convert';
import 'dart:core';

import 'package:http/http.dart' as http;

abstract class AppSevice {
  static const String _dataUri = 'https://retoolapi.dev/G6DW6s/data';

  static Future <List<Map<String,dynamic>>> listUser() async {
    try {
      final res = await http.get(Uri.parse(_dataUri));
      if(res.statusCode == 200){
        final dynamic liste = jsonDecode((res.body));
        return List<Map<String,dynamic>>.from(liste);
      }
      else{
        final code = res.statusCode;
        final raison = res.reasonPhrase;
        throw Exception("erreur de chargement:$code,$raison");
      }
    } catch (e,stackTrace) {
      print('une grande erreur en mense:$e,$stackTrace');
      rethrow;
      
    }
  }
}
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:translate_task/translate.dart';

class TranslateService {
  Future<TranslatorResponse?> showTranslate(
    String word,
    String from,
    String to,
  ) async {
    print('api');
    final url =
        'https://api.mymemory.translated.net/get?q=$word&langpair=$from|$to';
    final dio = Dio();
    final resp = await dio.get(url);

    //resp=>status code,data
    if (resp.statusCode == 200) {
      if (resp.data['Error'] != null) {
        print(resp.data['Error']);
        return null;
      }
      final m = translatorResponseFromJson(json.encode(resp.data));

      return m;
    }
  }
}

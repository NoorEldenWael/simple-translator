import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:translate_task/main.dart';
import 'translate_service.dart';
import 'translate.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final cont = TextEditingController();
  final translated = ''.obs;
  final service = TranslateService();
  static const List<DropdownMenuEntry<String>> languageEntries = [
    DropdownMenuEntry(value: 'af', label: 'Afrikaans'),
    DropdownMenuEntry(value: 'sq', label: 'Albanian'),
    DropdownMenuEntry(value: 'am', label: 'Amharic'),
    DropdownMenuEntry(value: 'ar', label: 'Arabic'),
    DropdownMenuEntry(value: 'hy', label: 'Armenian'),
    DropdownMenuEntry(value: 'az', label: 'Azerbaijani'),
    DropdownMenuEntry(value: 'eu', label: 'Basque'),
    DropdownMenuEntry(value: 'be', label: 'Belarusian'),
    DropdownMenuEntry(value: 'bn', label: 'Bengali'),
    DropdownMenuEntry(value: 'bs', label: 'Bosnian'),
    DropdownMenuEntry(value: 'bg', label: 'Bulgarian'),
    DropdownMenuEntry(value: 'ca', label: 'Catalan'),
    DropdownMenuEntry(value: 'ceb', label: 'Cebuano'),
    DropdownMenuEntry(value: 'ny', label: 'Chichewa'),
    DropdownMenuEntry(value: 'zh-CN', label: 'Chinese (Simplified)'),
    DropdownMenuEntry(value: 'zh-TW', label: 'Chinese (Traditional)'),
    DropdownMenuEntry(value: 'co', label: 'Corsican'),
    DropdownMenuEntry(value: 'hr', label: 'Croatian'),
    DropdownMenuEntry(value: 'cs', label: 'Czech'),
    DropdownMenuEntry(value: 'da', label: 'Danish'),
    DropdownMenuEntry(value: 'nl', label: 'Dutch'),
    DropdownMenuEntry(value: 'en', label: 'English'),
    DropdownMenuEntry(value: 'eo', label: 'Esperanto'),
    DropdownMenuEntry(value: 'et', label: 'Estonian'),
    DropdownMenuEntry(value: 'tl', label: 'Filipino'),
    DropdownMenuEntry(value: 'fi', label: 'Finnish'),
    DropdownMenuEntry(value: 'fr', label: 'French'),
    DropdownMenuEntry(value: 'fy', label: 'Frisian'),
    DropdownMenuEntry(value: 'gl', label: 'Galician'),
    DropdownMenuEntry(value: 'ka', label: 'Georgian'),
    DropdownMenuEntry(value: 'de', label: 'German'),
    DropdownMenuEntry(value: 'el', label: 'Greek'),
    DropdownMenuEntry(value: 'gu', label: 'Gujarati'),
    DropdownMenuEntry(value: 'ht', label: 'Haitian Creole'),
    DropdownMenuEntry(value: 'ha', label: 'Hausa'),
    DropdownMenuEntry(value: 'haw', label: 'Hawaiian'),
    DropdownMenuEntry(value: 'iw', label: 'Hebrew'),
    DropdownMenuEntry(value: 'hi', label: 'Hindi'),
    DropdownMenuEntry(value: 'hmn', label: 'Hmong'),
    DropdownMenuEntry(value: 'hu', label: 'Hungarian'),
    DropdownMenuEntry(value: 'is', label: 'Icelandic'),
    DropdownMenuEntry(value: 'ig', label: 'Igbo'),
    DropdownMenuEntry(value: 'id', label: 'Indonesian'),
    DropdownMenuEntry(value: 'ga', label: 'Irish'),
    DropdownMenuEntry(value: 'it', label: 'Italian'),
    DropdownMenuEntry(value: 'ja', label: 'Japanese'),
    DropdownMenuEntry(value: 'jw', label: 'Javanese'),
    DropdownMenuEntry(value: 'kn', label: 'Kannada'),
    DropdownMenuEntry(value: 'kk', label: 'Kazakh'),
    DropdownMenuEntry(value: 'km', label: 'Khmer'),
    DropdownMenuEntry(value: 'rw', label: 'Kinyarwanda'),
    DropdownMenuEntry(value: 'ko', label: 'Korean'),
    DropdownMenuEntry(value: 'ku', label: 'Kurdish (Kurmanji)'),
    DropdownMenuEntry(value: 'ky', label: 'Kyrgyz'),
    DropdownMenuEntry(value: 'lo', label: 'Lao'),
    DropdownMenuEntry(value: 'la', label: 'Latin'),
    DropdownMenuEntry(value: 'lv', label: 'Latvian'),
    DropdownMenuEntry(value: 'lt', label: 'Lithuanian'),
    DropdownMenuEntry(value: 'lb', label: 'Luxembourgish'),
    DropdownMenuEntry(value: 'mk', label: 'Macedonian'),
    DropdownMenuEntry(value: 'mg', label: 'Malagasy'),
    DropdownMenuEntry(value: 'ms', label: 'Malay'),
    DropdownMenuEntry(value: 'ml', label: 'Malayalam'),
    DropdownMenuEntry(value: 'mt', label: 'Maltese'),
    DropdownMenuEntry(value: 'mi', label: 'Maori'),
    DropdownMenuEntry(value: 'mr', label: 'Marathi'),
    DropdownMenuEntry(value: 'mn', label: 'Mongolian'),
    DropdownMenuEntry(value: 'my', label: 'Myanmar (Burmese)'),
    DropdownMenuEntry(value: 'ne', label: 'Nepali'),
    DropdownMenuEntry(value: 'no', label: 'Norwegian'),
    DropdownMenuEntry(value: 'or', label: 'Odia (Oriya)'),
    DropdownMenuEntry(value: 'ps', label: 'Pashto'),
    DropdownMenuEntry(value: 'fa', label: 'Persian'),
    DropdownMenuEntry(value: 'pl', label: 'Polish'),
    DropdownMenuEntry(value: 'pt', label: 'Portuguese'),
    DropdownMenuEntry(value: 'pa', label: 'Punjabi'),
    DropdownMenuEntry(value: 'ro', label: 'Romanian'),
    DropdownMenuEntry(value: 'ru', label: 'Russian'),
    DropdownMenuEntry(value: 'sm', label: 'Samoan'),
    DropdownMenuEntry(value: 'gd', label: 'Scots Gaelic'),
    DropdownMenuEntry(value: 'sr', label: 'Serbian'),
    DropdownMenuEntry(value: 'st', label: 'Sesotho'),
    DropdownMenuEntry(value: 'sn', label: 'Shona'),
    DropdownMenuEntry(value: 'sd', label: 'Sindhi'),
    DropdownMenuEntry(value: 'si', label: 'Sinhala'),
    DropdownMenuEntry(value: 'sk', label: 'Slovak'),
    DropdownMenuEntry(value: 'sl', label: 'Slovenian'),
    DropdownMenuEntry(value: 'so', label: 'Somali'),
    DropdownMenuEntry(value: 'es', label: 'Spanish'),
    DropdownMenuEntry(value: 'su', label: 'Sundanese'),
    DropdownMenuEntry(value: 'sw', label: 'Swahili'),
    DropdownMenuEntry(value: 'sv', label: 'Swedish'),
    DropdownMenuEntry(value: 'tg', label: 'Tajik'),
    DropdownMenuEntry(value: 'ta', label: 'Tamil'),
    DropdownMenuEntry(value: 'tt', label: 'Tatar'),
    DropdownMenuEntry(value: 'te', label: 'Telugu'),
    DropdownMenuEntry(value: 'th', label: 'Thai'),
    DropdownMenuEntry(value: 'tr', label: 'Turkish'),
    DropdownMenuEntry(value: 'tk', label: 'Turkmen'),
    DropdownMenuEntry(value: 'uk', label: 'Ukrainian'),
    DropdownMenuEntry(value: 'ur', label: 'Urdu'),
    DropdownMenuEntry(value: 'ug', label: 'Uyghur'),
    DropdownMenuEntry(value: 'uz', label: 'Uzbek'),
    DropdownMenuEntry(value: 'vi', label: 'Vietnamese'),
    DropdownMenuEntry(value: 'cy', label: 'Welsh'),
    DropdownMenuEntry(value: 'xh', label: 'Xhosa'),
    DropdownMenuEntry(value: 'yi', label: 'Yiddish'),
    DropdownMenuEntry(value: 'yo', label: 'Yoruba'),
    DropdownMenuEntry(value: 'zu', label: 'Zulu'),
  ];
  final from = ''.obs;
  final to = ''.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('simple translator', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(width: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text(
                    'From :',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  DropdownMenu(
                    dropdownMenuEntries: languageEntries,
                    onSelected: (value) {
                      from.value = value!;
                    },
                    enableSearch: true,
                    enableFilter: true,
                    requestFocusOnTap: true,
                    hintText: 'select language',
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text(
                    'To :',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  DropdownMenu(
                    dropdownMenuEntries: languageEntries,
                    onSelected: (value) {
                      to.value = value!;
                    },
                    enableSearch: true,
                    enableFilter: true,
                    requestFocusOnTap: true,
                    hintText: 'select language',
                  ),
                ],
              ),

              SizedBox(
                width: 300,
                child: TextField(
                  controller: cont,
                  decoration: InputDecoration(
                    hintText: 'enter word',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black, //  button color
                  foregroundColor: Colors.white, //  text/icon color
                ),
                onPressed: () async {
                  final word = cont.text.trim().replaceAll(' ', '%20');
                  if (box.get('${cont.text}_${from.value}_${to.value}') !=
                      null) {
                    translated.value = box.get(
                      '${cont.text}_${from.value}_${to.value}',
                    );
                    print(translated.value);
                    return;
                  }
                  final result = await service.showTranslate(
                    word,
                    from.value,
                    to.value,
                  );
                  if (result != null) {
                    translated.value = result.responseData.translatedText;
                    print(translated.value);
                  }

                  await box.put(
                    '${cont.text}_${from.value}_${to.value}',
                    translated.value,
                  );
                },
                child: Text('translate'),
              ),
              Obx(() => Text(translated.value)),
            ],
          ),
        ),
      ),
    );
  }
}

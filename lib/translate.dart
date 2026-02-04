// To parse this JSON data, do
//
//     final translatorResponse = translatorResponseFromJson(jsonString);

import 'dart:convert';

TranslatorResponse translatorResponseFromJson(String str) =>
    TranslatorResponse.fromJson(json.decode(str));

String translatorResponseToJson(TranslatorResponse data) =>
    json.encode(data.toJson());

class TranslatorResponse {
  final ResponseData responseData;
  final bool quotaFinished;
  final dynamic mtLangSupported;
  final String responseDetails;
  final int responseStatus;
  final dynamic responderId;
  final dynamic exceptionCode;
  final List<Match> matches;

  TranslatorResponse({
    required this.responseData,
    required this.quotaFinished,
    required this.mtLangSupported,
    required this.responseDetails,
    required this.responseStatus,
    required this.responderId,
    required this.exceptionCode,
    required this.matches,
  });

  factory TranslatorResponse.fromJson(Map<String, dynamic> json) =>
      TranslatorResponse(
        responseData: ResponseData.fromJson(json["responseData"]),
        quotaFinished: json["quotaFinished"],
        mtLangSupported: json["mtLangSupported"],
        responseDetails: json["responseDetails"],
        responseStatus: json["responseStatus"],
        responderId: json["responderId"],
        exceptionCode: json["exception_code"],
        matches: List<Match>.from(
          json["matches"].map((x) => Match.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "responseData": responseData.toJson(),
    "quotaFinished": quotaFinished,
    "mtLangSupported": mtLangSupported,
    "responseDetails": responseDetails,
    "responseStatus": responseStatus,
    "responderId": responderId,
    "exception_code": exceptionCode,
    "matches": List<dynamic>.from(matches.map((x) => x.toJson())),
  };
}

class Match {
  final String id;
  final String segment;
  final String translation;
  final String source;
  final String target;
  final int quality;
  final String? reference;
  final int usageCount;
  final dynamic subject;
  final String createdBy;
  final String lastUpdatedBy;
  final DateTime createDate;
  final DateTime lastUpdateDate;
  final double? match;
  final int? penalty;
  final String? model;

  Match({
    required this.id,
    required this.segment,
    required this.translation,
    required this.source,
    required this.target,
    required this.quality,
    required this.reference,
    required this.usageCount,
    required this.subject,
    required this.createdBy,
    required this.lastUpdatedBy,
    required this.createDate,
    required this.lastUpdateDate,
    required this.match,
    required this.penalty,
    this.model,
  });

  factory Match.fromJson(Map<String, dynamic> json) => Match(
    id: json["id"].toString(),
    segment: json["segment"],
    translation: json["translation"],
    source: json["source"],
    target: json["target"],
    quality: json["quality"] is int
        ? json["quality"]
        : int.parse(json["quality"]),
    reference: json["reference"],
    usageCount: json["usage-count"],
    subject: json["subject"],
    createdBy: json["created-by"],
    lastUpdatedBy: json["last-updated-by"],
    createDate: DateTime.parse(json["create-date"]),
    lastUpdateDate: DateTime.parse(json["last-update-date"]),
    match: json["match"]?.toDouble(),
    penalty: json["penalty"],
    model: json["model"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "segment": segment,
    "translation": translation,
    "source": source,
    "target": target,
    "quality": quality,
    "reference": reference,
    "usage-count": usageCount,
    "subject": subject,
    "created-by": createdBy,
    "last-updated-by": lastUpdatedBy,
    "create-date": createDate.toIso8601String(),
    "last-update-date": lastUpdateDate.toIso8601String(),
    "match": match,
    "penalty": penalty,
    "model": model,
  };
}

class ResponseData {
  final String translatedText;
  final double match;

  ResponseData({required this.translatedText, required this.match});

  factory ResponseData.fromJson(Map<String, dynamic> json) => ResponseData(
    translatedText: json["translatedText"],
    match: json["match"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "translatedText": translatedText,
    "match": match,
  };
}

import 'package:hive/hive.dart';

part 'entity.g.dart';

@HiveType(typeId: 1)
class TranslateEntity extends HiveObject {
  @HiveField(1)
  final int translatedId;
  @HiveField(2)
  final String trans;
  @HiveField(3)
  final String original;

  TranslateEntity({
    required this.translatedId,
    required this.trans,
    required this.original,
  });
}

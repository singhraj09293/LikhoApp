// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:hive/hive.dart';

part 'foldermodel.g.dart';

@HiveType(typeId: 1)
class FolderModel extends HiveObject {
  @HiveField(0)
  String name;
  @HiveField(1)
  String emoji;
  FolderModel({required this.name, this.emoji = '📁'});
}

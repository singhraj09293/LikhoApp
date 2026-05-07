// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:hive/hive.dart';

part 'notesmodel.g.dart';

@HiveType(typeId: 0)
class NotesModel extends HiveObject {
  @HiveField(0)
  final String title;
  @HiveField(1)
  final String desciption;
  @HiveField(2)
  bool isStarred;
  @HiveField(3)
  bool isArchieved;
  @HiveField(4)
  bool isTrashed;
  @HiveField(5)
  String? folderName;

  NotesModel({
    required this.title,
    required this.desciption,
    this.isStarred = false,
    this.isArchieved = false,
    this.isTrashed = false,
    this.folderName,
  });
}

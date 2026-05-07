import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/Models/foldermodel.dart';

class FolderProvider extends ChangeNotifier {
  List<FolderModel> folderModel = [];
  final box = Hive.box<FolderModel>('folder');
  FolderProvider(){
    folderModel=box.values.toList();
  }

  void addFolder(String name ,String emoji) {
    final folder = FolderModel(name: name,emoji: emoji);
    folderModel.add(folder);
    box.add(folder);
    notifyListeners();
  }

  void removeFolder(int index) {
    folderModel.removeAt(index);
    box.deleteAt(index);
    notifyListeners();
  }
}

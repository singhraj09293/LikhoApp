import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/Models/notesmodel.dart';

class NotesProvider extends ChangeNotifier {
  List<NotesModel> notesModel = [];
  final box = Hive.box<NotesModel>('notes');
  NotesProvider() {
    notesModel = box.values.toList();
  }

  void addNotes(String title, String desc,String? folderName) {
    final notes = NotesModel(title: title, desciption: desc,folderName:folderName);
    notesModel.add(notes);
    box.add(notes);
    notifyListeners();
  }

  void removeNOtes(int index) {
    notesModel.removeAt(index);
    box.deleteAt(index);
    notifyListeners();
  }

  void updateNotes(String title, String desc, int index,String? folderName) {
    notesModel[index] = new NotesModel(title: title, desciption: desc,folderName: folderName);
    box.putAt(index, NotesModel(title: title, desciption: desc,folderName: folderName));
    notifyListeners();
  }

  void toggleStar(int index) {
    notesModel[index].isStarred = !notesModel[index].isStarred;
    notifyListeners();
  }

  void toggleArchieved(int index) {
    notesModel[index].isArchieved = !notesModel[index].isArchieved;
    notifyListeners();
  }

  void moveToTrash(int index) {
    notesModel[index].isTrashed = true;
    box.putAt(index, notesModel[index]);
    notifyListeners();
  }

  void restoreTrash(int index) {
    notesModel[index].isTrashed = false;
    box.putAt(index, notesModel[index]);
    notifyListeners();
  }
}

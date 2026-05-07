import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/folders/archieved.dart';
import 'package:notes_app/folders/folderscreen.dart';
import 'package:notes_app/folders/starred.dart';
import 'package:notes_app/folders/trash.dart';
import 'package:notes_app/pages/home_detail.dart';
import 'package:notes_app/pages/home_page.dart';
import 'package:notes_app/provider/folder_provider.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/provider/theme_model.dart';
import 'package:provider/provider.dart';

class Folders extends StatefulWidget {
  const Folders({super.key});

  @override
  State<Folders> createState() => _FoldersState();
}

class _FoldersState extends State<Folders> {
  final _folderController = TextEditingController();
  final _emojiController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final folder = context.watch<FolderProvider>().folderModel;
    final provider = context.watch<NotesProvider>();
    final themeProvider = context.watch<ThemeModel>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 40.0),
        child: CircleAvatar(
          backgroundColor: Color(0xff3F7EE8),
          radius: 30,
          child: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return HomeDetail(title: '', desc: '', index: -1);
                  },
                ),
              );
            },
            icon: Icon(
              Icons.add,
              color: Theme.of(context).iconTheme.color,
              size: 30,
            ),
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          'Likho !',
          style: TextStyle(
            fontSize: 30,
            color: Theme.of(context).textTheme.bodyLarge?.color,
          ),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              themeProvider.toggleDark();
            },
            icon: themeProvider.isDark
                ? Icon(CupertinoIcons.sun_max)
                : Icon(CupertinoIcons.sun_max_fill, size: 30),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 55,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 7.0),
                child: TextField(
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search..',
                    hintStyle: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(5),
              ),
              child: ListView(
                padding: EdgeInsets.all(5),
                children: [
                  ListTile(
                    leading: Icon(Icons.layers, color: Color(0xFF4A90D9)),
                    title: Text('All Documents'),
                    trailing: Text(
                      '${provider.notesModel.where((n) => !n.isTrashed).length}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return HomePage();
                          },
                        ),
                      );
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.star_border, color: Color(0xFFFFB800)),
                    title: Text('Starred'),
                    trailing: Text(
                      '${provider.notesModel.where((n) => n.isStarred).length}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Starred();
                          },
                        ),
                      );
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.archive_outlined,
                      color: Color(0xFF2ECC71),
                    ),
                    title: Text('Archieved'),
                    trailing: Text(
                      '${provider.notesModel.where((n) => n.isArchieved).length}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Archieved();
                          },
                        ),
                      );
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.delete_outline,
                      color: Color(0xFFE74C3C),
                    ),
                    title: Text('Trash'),
                    trailing: Text(
                      '${provider.notesModel.where((n) => n.isTrashed).length}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Trash();
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Folders',
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('New Folder'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: _folderController,
                              decoration: InputDecoration(
                                hintText: 'Folder Name',
                              ),
                            ),
                            TextField(
                              controller: _emojiController,
                              decoration: InputDecoration(
                                hintText: 'Emoji e.g 📁',
                              ),
                            ),
                          ],
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<FolderProvider>().addFolder(
                                _folderController.text,
                                _emojiController.text,
                              );
                              Navigator.pop(context);
                              _folderController.clear();
                              _emojiController.clear();
                            },
                            child: Text('Save'),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 230,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(5),
              ),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    onLongPress: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Delete Folder?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                context.read<FolderProvider>().removeFolder(
                                  index,
                                );
                                Navigator.pop(context);
                              },
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      );
                    },
                    title: Text(folder[index].name),
                    leading: Text(
                      folder[index].emoji,
                      style: TextStyle(fontSize: 24),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Folderscreen(folderName: folder[index].name);
                          },
                        ),
                      );
                    },
                  );
                },
                itemCount: folder.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

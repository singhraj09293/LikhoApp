import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/pages/home_detail.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/provider/theme_model.dart';
import 'package:provider/provider.dart';

class Folderscreen extends StatefulWidget {
  final String folderName;
  const Folderscreen({super.key, required this.folderName});

  @override
  State<Folderscreen> createState() => _FolderscreenState();
}

class _FolderscreenState extends State<Folderscreen> {
  String searchText = '';
  @override
  Widget build(BuildContext context) {
    final provider = context
        .watch<NotesProvider>()
        .notesModel
        .where(
          (notes) =>
              notes.folderName == widget.folderName &&
              !notes.isTrashed &&
              notes.title.toLowerCase().contains(searchText.toLowerCase()),
        )
        .toList();
    final themeProvider = context.watch<ThemeModel>();
    return Scaffold(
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
                    return HomeDetail(
                      title: '',
                      desc: '',
                      index: -1,
                      folderName: widget.folderName,
                    );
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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          'Likho !',
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge?.color,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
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
        padding: const EdgeInsets.all(10.0),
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
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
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
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                widget.folderName,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: provider.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 1,
                    color: Theme.of(context).colorScheme.surface,
                    margin: EdgeInsets.all(10),
                    child: ListTile(
                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('Dlete note'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.read<NotesProvider>().removeNOtes(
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
                      onTap: () {
                        final actualIndex = context
                            .read<NotesProvider>()
                            .notesModel
                            .indexOf(provider[index]);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return HomeDetail(
                                title: provider[index].title,
                                desc: provider[index].desciption,
                                index: actualIndex,
                                folderName: widget.folderName,
                              );
                            },
                          ),
                        );
                      },
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      title: Text(
                        provider[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.bodyLarge?.color,
                        ),
                      ),
                      subtitle: Text(provider[index].desciption),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

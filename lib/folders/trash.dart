import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/pages/home_detail.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/provider/theme_model.dart';
import 'package:provider/provider.dart';

class Trash extends StatelessWidget {
  const Trash({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context
        .watch<NotesProvider>()
        .notesModel
        .where((notes) => notes.isTrashed)
        .toList();
    final themeProvider = context.watch<ThemeModel>();
    return Scaffold(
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
                'Trash Notes',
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
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              final actualIndex = context
                                  .read<NotesProvider>()
                                  .notesModel
                                  .indexOf(provider[index]);
                              context.read<NotesProvider>().restoreTrash(
                                actualIndex,
                              );
                            },
                            icon: Icon(Icons.restore),
                            color: Colors.green,
                          ),
                          IconButton(
                            onPressed: () {
                              final actualIndex = context
                                  .read<NotesProvider>()
                                  .notesModel
                                  .indexOf(provider[index]);
                              context.read<NotesProvider>().removeNOtes(
                                actualIndex,
                              );
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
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

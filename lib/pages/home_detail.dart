import 'package:flutter/material.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:provider/provider.dart';

class HomeDetail extends StatefulWidget {
  final title;
  final desc;
  final index;
  final String? folderName;

  const HomeDetail({
    super.key,
    required this.title,
    required this.desc,
    required this.index,
    this.folderName,
  });

  @override
  State<HomeDetail> createState() => _HomeDetailState();
}

class _HomeDetailState extends State<HomeDetail> {
  final _titleController = TextEditingController();
  final descController = TextEditingController();
  @override
  void initState() {
    _titleController.text = widget.title;
    descController.text = widget.desc;
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NotesProvider>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: CircleAvatar(
              radius: 35,
              backgroundColor: Color(0xff3F7EE8),
              child: IconButton(
                onPressed: () {
                  if (widget.index == -1) {
                    provider.addNotes(
                      _titleController.text,
                      descController.text,
                      widget.folderName,
                    );
                  } else {
                    provider.updateNotes(
                      _titleController.text,
                      descController.text,
                      widget.index,
                      widget.folderName,
                    );
                  }
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.check,
                  color: Theme.of(context).iconTheme.color,
                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              if (widget.index != -1) {
                provider.moveToTrash(widget.index);
                Navigator.pop(context);
              }
            },
            icon: Icon(
              Icons.delete,
              color:
                  widget.index != -1 &&
                      context
                          .watch<NotesProvider>()
                          .notesModel[widget.index]
                          .isTrashed
                  ? Colors.red
                  : null,
            ),
          ),
          IconButton(
            onPressed: () {
              if (widget.index != -1) {
                provider.toggleStar(widget.index);
              }
            },
            icon:
                widget.index != -1 &&
                    context
                            .watch<NotesProvider>()
                            .notesModel[widget.index]
                            .isStarred ==
                        true
                ? Icon(Icons.star, color: Color(0xFFFFB800))
                : Icon(Icons.star_border),
          ),
          IconButton(
            onPressed: () {
              if (widget.index != -1) {
                provider.toggleArchieved(widget.index);
              }
            },
            icon:
                widget.index != -1 &&
                    context
                            .watch<NotesProvider>()
                            .notesModel[widget.index]
                            .isArchieved ==
                        true
                ? Icon(Icons.archive, color: Color(0xFF2ECC71))
                : Icon(Icons.archive_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              textInputAction: TextInputAction.next,
              controller: _titleController,
              textCapitalization: TextCapitalization.words,
              style: TextStyle(
                // ✅ add this
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                hintText: 'Title..',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
                border: InputBorder.none,
              ),
            ),
            Divider(),
            TextField(
              textInputAction: TextInputAction.newline,
              controller: descController,
              maxLines: null,
              decoration: InputDecoration(
                hintText: 'Write description here...',
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

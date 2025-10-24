import 'package:dairyysqflite/note.dart';
import 'package:dairyysqflite/note_repository.dart';
import 'package:flutter/material.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _insertNote, icon: Icon(Icons.done))],
        centerTitle: true,
        title: Text('Add Note'),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Column(
          children: [
            TextField(
              controller: _title,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'Title...',
              ),
            ),
            SizedBox(height: 5),
            Expanded(
              child: TextField(
                controller: _description,
                textAlignVertical: TextAlignVertical.bottom,
                expands: true,
                maxLines: null,
                minLines: null,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: 'Description...',
                ),
              ),
            ),
            SizedBox(height: 5),
            TextButton(onPressed: () {}, child: Text('data')),
          ],
        ),
      ),
    );
  }

  _insertNote() async {
    final note = Note(
      title: _title.text,
      description: _description.text,
      createdAt: DateTime.now(),
    );
    await NotesRepository().insert(note: note);
  }
}

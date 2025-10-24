import 'package:dairyysqflite/add_note_screen.dart';
import 'package:dairyysqflite/item_note.dart';
import 'package:dairyysqflite/note_repository.dart';
import 'package:flutter/material.dart';

import 'note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Diary'),
        centerTitle: true,
        actions: [IconButton(onPressed: () => setState(() {

        }), icon: Icon(Icons.refresh))],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNoteScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: NotesRepository().getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.data == null || snapshot.data!.isEmpty) {
              return Center(child: Text('Empty'));
            }
            return ListView(
              padding: EdgeInsets.all(15),
              children: [for (var note in snapshot.data!) ItemNote(note: note)],
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}

/*FutureBuilder(
        future: NotesRepository().getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.data == null || snapshot.data!.isEmpty) {
              return Center(child: Text('Empty'));
            }
            return ListView(
              padding: EdgeInsets.all(15),
              children: [for (var note in snapshot.data!) ItemNote(note: note)],
            );
          }
          return SizedBox();
        },
      )*/

/*FutureBuilder(
        future: NotesRepository().getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No notes yet.'));
          }

          final notes = snapshot.data! as List<Note>;
          return ListView(
            padding: EdgeInsets.all(15),
            children: [for (var note in notes) ItemNote(note: note)],
          );
        },
      )*/

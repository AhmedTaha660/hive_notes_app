import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../components/note_card.dart';
import '../constants/colors.dart';
import '../data/note_model.dart';
import 'add_edit_note_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Note>('notes');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Welcome!',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: mainColor,
      ),

      // 👇 هنا استخدمنا ValueListenableBuilder
      body: ValueListenableBuilder(
        valueListenable: box.listenable(), // أي تغيير في box هيعمل rebuild
        builder: (context, Box<Note> notesBox, _) {
          if (notesBox.isEmpty) {
            return const Center(child: Text('No notes yet.'));
          }

          return ListView.builder(
            itemCount: notesBox.length,
            itemBuilder: (context, index) {
              final note = notesBox.getAt(index)!;

              return NoteCard(
                note: note,
                cardColor: noteColors[index % noteColors.length],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddEditNoteScreen(note: note),
                  ),
                ),
                onDelete: () {
                  notesBox.deleteAt(index); // الحذف من Hive مباشرة
                },
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: mainColor,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditNoteScreen()),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../db_helper.dart';
import 'package:intl/intl.dart';
import '../models/note.dart';
import 'note_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> notes = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void loadNotes() async {
    final data = await DBHelper.getNotes();
    setState(() {
      notes = data.map((e) => Note.fromMap(e)).toList();
    });
  }

  void searchNotes(String keyword) async {
    if (keyword.isEmpty) {
      loadNotes();
      return;
    }
    final data = await DBHelper.searchNotes(keyword);
    setState(() {
      notes = data.map((e) => Note.fromMap(e)).toList();
    });
  }

  void deleteNote(int id) async {
    await DBHelper.delete(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                filled: true,
                fillColor: Colors.grey[200],
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: searchNotes,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (_, index) {
          final note = notes[index];
          final date = DateFormat.yMMMd().format(DateTime.parse(note.date));
          return Card(
            color: Color(int.parse(note.color)),
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${note.content}\n$date", maxLines: 2, overflow: TextOverflow.ellipsis),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NoteFormScreen(note: note)),
              ).then((_) => loadNotes()),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => deleteNote(note.id!),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => NoteFormScreen(),
          ),
        ).then((_) => loadNotes()),
        child: const Icon(Icons.add),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../db_helper.dart';
import 'package:personalnotes/models/note.dart';

class NoteFormScreen extends StatefulWidget {
  final Note? note;
  const NoteFormScreen({super.key, this.note});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  int selectedColor = Colors.amber.value;

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      selectedColor = int.parse(widget.note!.color); // from DB (stored as String)
    }
  }

  void saveNote() async {
    if (_formKey.currentState!.validate()) {
      final newNote = Note(
        title: _titleController.text,
        content: _contentController.text,
        color: selectedColor.toString(), // store as string in DB
        date: DateTime.now().toIso8601String(),
      );

      if (widget.note == null) {
        await DBHelper.insert(newNote.toMap());
      } else {
        await DBHelper.update(newNote.toMap(), widget.note!.id!);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorOptions = [
      Colors.amber,
      Colors.green,
      Colors.pinkAccent,
      Colors.blueAccent,
      Colors.orange,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(widget.note == null ? "Add Note" : "Edit Note")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (value) => value!.isEmpty ? 'Please enter title' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(labelText: "Content"),
                maxLines: 5,
                validator: (value) => value!.isEmpty ? 'Please enter content' : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: colorOptions.map((color) {
                  return GestureDetector(
                    onTap: () => setState(() => selectedColor = color.value),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: selectedColor == color.value
                            ? Border.all(width: 3, color: Colors.black)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: saveNote,
                icon: const Icon(Icons.save),
                label: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
































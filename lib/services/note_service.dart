import '../database/database_helper.dart';
import '../models/note.dart';

class NoteService {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  Future<List<Note>> getNotes() async {
    try {
      final notesData = await _databaseHelper.getNotes();
      return notesData.map((noteMap) => Note.fromMap(noteMap)).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des notes: $e');
    }
  }

  Future<Note> createNote(String title, String content) async {
    try {
      final note = Note(
        title: title,
        content: content,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      final id = await _databaseHelper.insertNote(note.toMap());
      return note.copyWith(id: id);
    } catch (e) {
      throw Exception('Erreur lors de la création de la note: $e');
    }
  }

  Future<Note> updateNote(Note note) async {
    try {
      final updatedNote = note.copyWith(updatedAt: DateTime.now());
      await _databaseHelper.updateNote(
        updatedNote.id!, 
        updatedNote.toMap()
      );
      return updatedNote;
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour de la note: $e');
    }
  }

  Future<void> deleteNote(int id) async {
    try {
      await _databaseHelper.deleteNote(id);
    } catch (e) {
      throw Exception('Erreur lors de la suppression de la note: $e');
    }
  }

  Future<Note?> getNoteById(int id) async {
    try {
      // Implémentation pour récupérer une note spécifique par ID
      final notes = await getNotes();
      return notes.firstWhere((note) => note.id == id);
    } catch (e) {
      throw Exception('Erreur lors de la récupération de la note: $e');
    }
  }
}
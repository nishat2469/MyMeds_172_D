import 'package:supabase_flutter/supabase_flutter.dart';

class NotesDatabase{
  final table = Supabase.instance.client.from('notes');
  //insert
  Future<void>createNotes(String content)async{
    await table.insert({'content': content});
  }
  //Update
  Future<void>updateNotes(dynamic noteID, String content)async{
    await table.update({'content': content}).eq('id', noteID);
  }
  //Delete
  Future<void>deleteNotes(dynamic noteId)async{
    await table.delete().eq('id', noteId);
  }
}

//note_database.dart
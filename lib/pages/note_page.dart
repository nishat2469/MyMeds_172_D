import 'package:flutter/material.dart';
import 'package:med/notes/notes_database.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final _noteController = TextEditingController();
  final notesdb = NotesDatabase();
  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add new note"),
        content: TextField(controller: _noteController),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _noteController.clear();
            },
            child: Text("Cancel"),
          ),
          IconButton(
            onPressed: () async {
              try {
                await notesdb.createNotes(_noteController.text);
                if(mounted){
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Insertion done")));
                }
              } catch (e) {
                if(mounted){
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Error: $e")));
                }
              }
            },
            icon: Text("Save"),
          ),
        ],
      ),
    );
  }
 void deleteNotes(dynamic id) async {
    try {
      await notesdb.deleteNotes(id);
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Deletion Successful")));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }
  void updateNotes(dynamic id, String oldContent) {
    _noteController.text = oldContent;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Update note"),
        content: TextField(controller: _noteController),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _noteController.clear();
            },
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              try {
                //final updateNote = _noteController.text;
                await notesdb.updateNotes(id, _noteController.text);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Update Successfully")),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Error: $e")));
                }
              }
              Navigator.pop(context);
              _noteController.clear();
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
          stream: notesdb.table.stream(primaryKey: ['id']),
          builder: (context, snapshot){
            if(!snapshot.hasData){
              return CircularProgressIndicator();
            }
            final notes = snapshot.data!; //data note e rakhsi store kore ,,index dhore dhore data fetch korbo

            return ListView.builder(
              itemCount: notes.length,  //length of notes
              itemBuilder:(context,index){
                final note=notes[index]; //index wise data fetch korbo
                final id=note['id '];//index wise id fetch korbo
                final content=note['content'];//index wise content fetch korbo
                return Card(
                  child: ListTile(
                  
                     title: Text(content),
                     trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: (){}, icon:Icon(Icons.delete) ),
                        IconButton(onPressed: (){}, icon:Icon(Icons.edit) ),
                      ],
                     ) ,
                  ),
                );
              }
              );
          }
      ),
    );
  }
}


//note_page.dart
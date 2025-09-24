import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';


class DbHelper {

   DbHelper._();

  /*static DBHelper getInstance(){
    return DBHelper._();
  }*/
  static final DbHelper instance = DbHelper._();

  Database? mDb;
  static const String todoTable = "todo_table";
  static const String columnTodoId = "todo_id";
  static const String columnTodoTitle = "todo_title";
  static const String columnTodoDesc = "todo_desc";
  
  static const String columnTodoIsCompleted = "todo_iscompleted";
  static const String columnTodoCreatedAt = "todo_created_at";

  Future<Database> initDB() async {
    mDb ??= await openDB();
    return mDb!;
  }

  Future<Database> openDB() async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
   // print("appDocDir: ${appDocDir.path}");

    //data/data/com.example.db_exp_422/app_flutter/notesDB.db
    String dbPath = join(appDocDir.path, "todoDB.db");

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        /// tables creation

        db.execute(
          "create table $todoTable ( $columnTodoId integer primary key autoincrement, $columnTodoTitle text, $columnTodoDesc text, $columnTodoCreatedAt text, $columnTodoIsCompleted integer   )",
        );
      },
    );
  }

  /// insert
  Future<bool> insertNote({
    required String title, 
    required String desc,
    bool isCompleted = false,
    }) async{


    var db = await initDB();

    int rowsEffected = await db.insert(todoTable, {
      columnTodoTitle : title,
      columnTodoDesc : desc,
      columnTodoCreatedAt : DateTime.now().microsecond,
      columnTodoIsCompleted : isCompleted,

      
    });

    return rowsEffected>0;
  }
  /// fetch
  Future<List<Map<String, dynamic>>> fetchAllNotes() async{
    var db = await initDB();
    
    return await db.query(todoTable);
  }
  /// update
  Future<bool> updateNote({required int id, int ?isCompleted, String ? title, String ? desc}) async{
    var db = await initDB();
    int rowsEffected = await db.update(todoTable, {
      columnTodoTitle : title,
      columnTodoDesc : desc,
      columnTodoIsCompleted: isCompleted,
    }, where: "$columnTodoId = ?", whereArgs: [id]);
    return rowsEffected>0;
  }

  /// delete
  Future<bool> deleteNote(int id) async{
    var db = await initDB(); 
    int rowsEffected = await db.delete(todoTable, where: "$columnTodoId = ?", whereArgs: [id]);
    return rowsEffected>0;
    }
  
  

}
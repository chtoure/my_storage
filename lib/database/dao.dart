
// DAO : Datat Acces Object

import 'package:my_storage/models/document.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'dart:io' as io;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DaoDocument {
  static Database? database;
  static String tableName = "documents";
  static String dropTableDefinition=" DROP TABLE IF EXISTS documents ;";

  static Future<void> init() async{

    var databaseFactory = databaseFactoryFfi;
    final io.Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    
    //Create path for database
    String dbPath = p.join(appDocumentsDir.path, "databases", "myDb.db");
    DaoDocument.database = await databaseFactory.openDatabase(
      dbPath,
    );

    //await DaoDocument.database?.execute(DaoDocument.dropTableDefinition);

    await DaoDocument.database?.execute('''
      CREATE TABLE IF NOT EXISTS documents (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          description TEXT,
          filePath TEXT,
          user TEXT
      )
    ''');

  }

  Future<List<Document>> getAll() async {
    final List<Map<String, Object?>>? documentsMaps = await DaoDocument.database?.query(DaoDocument.tableName);
    return Document.mapsToDocuments(documentsMaps ?? []);
  }

  // static Future<void> insertDoc() async {
  //   try {
  //     List<Document> list_documents = Document.seed5();
  //     for (var doc in list_documents) {
  //       await DaoDocument.database?.insert(DaoDocument.tableName, doc.toMap());
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  Future<int?> createDoc(Document doc) async {
    return await DaoDocument.database?.insert(DaoDocument.tableName, doc.toMap2());
  }

  Future<int?> deleteDoc(int id) async{
    return await DaoDocument.database?.delete(DaoDocument.tableName, 
      where: 'id=?',
      whereArgs: [id],
    );
  }


  Future<bool?> updateDocument(Document doc) async{
   try {
      DaoDocument.database?.update(DaoDocument.tableName,doc.toMap2(), where: 'id=?',
      whereArgs: [doc.id]);
      return true; // Retourne `true` si au moins une ligne a été modifiée
    } catch (e) {
      print("Erreur lors de la mise à jour du document : $e");
      return false;
    }
  }


}



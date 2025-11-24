import 'package:flutter/material.dart';
import 'package:my_storage/App.dart';
import 'package:my_storage/database/dao.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

 Future <void> main()  async{
  sqfliteFfiInit();
  await DaoDocument.init();
  runApp(const App()); 
}





// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';

// // ...

// await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
// );


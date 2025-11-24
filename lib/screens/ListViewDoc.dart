// import 'package:flutter/material.dart';
// import 'package:my_storage/database/dao.dart';
// import 'package:my_storage/models/document.dart';

// class ListViewDoc extends StatefulWidget {
//   const ListViewDoc({super.key});

//   @override
//   State<ListViewDoc> createState() => _ListViewDocState();
// }

// class _ListViewDocState extends State<ListViewDoc> {
//   List<Document> documents=[] ;

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     recupDocs();
//   }

//   Future<void> recupDocs() async {
//      documents = await DaoDocument.getAll();
//     setState(() {
//      documents=documents;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: ListView(
//         children: documents.map((item) {
//           return ListTile(
//             leading: const Icon(Icons.document_scanner),
//             title: Text(item.title +"  "+" Description  "+ item.filePath+"  "+item.user),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

































// // class ListViewDoc extends StatelessWidget {
// //   const ListViewDoc({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     Future<Expanded> affichageDocs() async {
// //       List<Document> documents = await DaoDocument.getAll();
// //       return Expanded(
// //         child: ListView (
// //         children: documents.map((item) {
// //           return ListTile(
// //             leading: const Icon(Icons.document_scanner),
// //             title: Text(item.title +"  "+" Description  "+ item.filePath+"  "+item.user),
// //           );
// //         }).toList(),
// //       ),
// //       );
// //     }
    
// //     return FutureBuilder<Expanded>(
// //         future: affichageDocs(), // Appelle la fonction asynchrone
// //         builder: (context, snapshot) {
// //           if (snapshot.hasData) {
// //             // Retourne le ListView une fois chargé
// //             return snapshot.data!;
// //           } else if (snapshot.hasError) {
// //             // Retourne un indicateur de chargement
// //             return Text('${snapshot.error}');
// //           }

// //           // Affiche un indicateur de chargement pendant l'attente
// //           return const Center(child: CircularProgressIndicator());


// //         }
// //       );
// //   }
// // }





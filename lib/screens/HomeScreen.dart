import 'package:flutter/material.dart';
import 'package:my_storage/database/dao.dart';
import 'package:my_storage/models/document.dart';
import 'package:my_storage/screens/forms/UpdateDocumentScreen.dart';
import 'package:my_storage/viewModels/DocumentViewModel.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    DocumentViewModel documentViewModel= new DocumentViewModel(model: DaoDocument());
    print(documentViewModel.documents.length);


    return ListenableBuilder(
        listenable: documentViewModel, 
        builder: (context, _) {
          return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue[400],
            title: Text("Home"),
          ),
          body: Padding(
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: documentViewModel.documents.length,
                    itemBuilder: (context,index){
                      //Text("Liste Des Documents");
                      Document doc= documentViewModel.documents[index];
                      return ListTile(
                        title: Text(doc.title), //Titre
                        subtitle: Text(doc.user), //Sous Titre
                        leading: Icon(Icons.document_scanner_outlined), // Mets au debut de la ligne
                        trailing: Container(
                          width: 100.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                                    onPressed: (){
                                      Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => UpdateDocumentScreen(document: doc),
                                      ),
                                    ).then((updatedDoc) {
                                      if (updatedDoc != null) {
                                       
                                      }
                                    });

                                    }, 
                                    icon: Icon(Icons.edit)
                            ),
                            IconButton(
                                    onPressed: (){
                                      documentViewModel.delete(doc);
                                    }, 
                                    icon: Icon(Icons.delete)
                            ),
                          ],
                        ),
                        ),// Mets  a la fin de la ligne
                        onTap: () {},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, "/form");
            },
            child: Icon(Icons.add),
          ),
        );
      }
    );
       }

  }

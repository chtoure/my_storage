import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:my_storage/database/dao.dart';
import 'package:my_storage/models/document.dart';
import 'package:my_storage/viewModels/DocumentViewModel.dart';
import 'package:path_provider/path_provider.dart';



class FromDocumentScreen extends StatefulWidget {
  const FromDocumentScreen({super.key});

  @override
  State<FromDocumentScreen> createState() => _FromDocumentScreenState();
}

class _FromDocumentScreenState extends State<FromDocumentScreen> {
   DocumentViewModel viewModel = new DocumentViewModel(model: DaoDocument());
   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
        final TextEditingController _titleController = TextEditingController();
        final TextEditingController _descriptionController = TextEditingController();
        File? destinationFile ;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
     listenable: viewModel, 
      builder: (context,child) {
    
        


        Future<void> selectionFile() async {
          FilePickerResult? result = await FilePicker.platform.pickFiles();
          
          if (result != null) {
            File sourceFile = File(result.files.single.path!);

            // Obtenir le dossier d'application pour le stockage
            Directory appDir = await getApplicationDocumentsDirectory();
            String newPath = "${appDir.path}/fichiers"; // Dossier cible
            Directory targetDir = Directory(newPath);

            // Vérifier si le dossier existe, sinon le créer
            if (!targetDir.existsSync()) {
              targetDir.createSync(recursive: true);
            }

            // Copier le fichier sélectionné dans le dossier cible
            String fileName = result.files.single.name;
            File destinationFile = File("$newPath/$fileName");
            await sourceFile.copy(destinationFile.path);
            setState(() {
              destinationFile=destinationFile;
            });
            print("Fichier enregistré dans : ${destinationFile.path}");
          } else {
            print("Sélection annulée");
          }
}

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.red[400],
            title: Text("Form"),
          ),
          body: Padding(
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
            child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18.0,),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: 'Enter the title',
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if(value !=null && value.length>3){
                      return null;
                    }
                    return "Title field is required";
                  },
                ),
                const SizedBox(height: 20.0,),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    hintText: 'Enter the description',
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if(value == "" || (value !=null && value.length > 10) ){
                      return null;
                    }
                    return "Description field is optional";
                  },
                ),

                Row(
                  children:[
                    IconButton(
                      onPressed: () async{
                        selectionFile();
                      },
                      icon:const Icon(Icons.file_upload),
                    ),
                    Expanded(
                      child:Text(destinationFile==null ? "Selectionner Un Fichier": destinationFile?.path ?? "Error")
                    )
                  ],
                ),


                const SizedBox(height: 18.0,),
                ElevatedButton(
                onPressed: () async{
                  if(_formKey.currentState!.validate()){
                   
                    Document doc= new Document(
                      title: _titleController.text, 
                      filePath:  destinationFile?.path ?? " ",
                      user: "  ",
                      description: _descriptionController.text
                    );
                    viewModel.create(doc);
                    Color snakeBarBgColor=Colors.red;

                    if (viewModel.isOk) {
                      snakeBarBgColor=Colors.green;
                    }

                    ScaffoldMessenger.of(context)
                      .showSnackBar( SnackBar(
                        content: Text(viewModel.message),
                        backgroundColor: snakeBarBgColor,
                    ));

                    if (viewModel.isOk) {
                      viewModel.clerMessages();
                      Navigator.pushNamed(context, "/home");
                    }
                     
                  }
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save),
                    SizedBox(width: 4.0)
                  ],
                ),
              ),
              ],
            ),
          ),
        )
        );
      }
    );

  }
}














import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:my_storage/database/dao.dart';
import 'package:my_storage/models/document.dart';
import 'package:my_storage/viewModels/DocumentViewModel.dart';
import 'package:path_provider/path_provider.dart';

class UpdateDocumentScreen extends StatefulWidget {
  final Document document;

  const UpdateDocumentScreen({super.key, required this.document});

  @override
  State<UpdateDocumentScreen> createState() => _UpdateDocumentScreenState();
}

class _UpdateDocumentScreenState extends State<UpdateDocumentScreen> {
  DocumentViewModel viewModel = DocumentViewModel(model: DaoDocument());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  File? destinationFile;

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.document.title;
    _descriptionController.text = widget.document.description ?? "";
    destinationFile = widget.document.filePath.isNotEmpty ? File(widget.document.filePath) : null;
  }

  Future<void> selectionFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      File sourceFile = File(result.files.single.path!);

      // Obtenir le dossier de stockage
      Directory appDir = await getApplicationDocumentsDirectory();
      String newPath = "${appDir.path}/fichiers";
      Directory targetDir = Directory(newPath);

      // Créer le dossier s'il n'existe pas
      if (!targetDir.existsSync()) {
        targetDir.createSync(recursive: true);
      }

      // Copier le fichier sélectionné
      String fileName = result.files.single.name;
      File newFile = File("$newPath/$fileName");
      await sourceFile.copy(newFile.path);

      setState(() {
        destinationFile = newFile;
      });

      print("Fichier mis à jour dans : ${newFile.path}");
    } else {
      print("Sélection annulée");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Modifier le Document"),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18.0),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: 'Modifier le titre',
                  labelText: 'Titre',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != null && value.length > 3) {
                    return null;
                  }
                  return "Le champ titre est requis";
                },
              ),
              const SizedBox(height: 20.0),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  hintText: 'Modifier la description',
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20.0),
              Row(
                children: [
                  IconButton(
                    onPressed: selectionFile,
                    icon: const Icon(Icons.file_upload),
                  ),
                  Expanded(
                    child: Text(
                      destinationFile == null
                          ? "Sélectionner un fichier"
                          : destinationFile?.path ?? "Erreur",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18.0),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    Document updatedDoc = Document(
                      id: widget.document.id, // ID du document existant
                      title: _titleController.text,
                      filePath: destinationFile?.path ?? widget.document.filePath,
                      user: widget.document.user,
                      description: _descriptionController.text,
                    );

                    viewModel.update(updatedDoc);
                    Color snackBarBgColor = Colors.red;

                    if (viewModel.isOk) {
                      snackBarBgColor = Colors.green;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(viewModel.message),
                        backgroundColor: snackBarBgColor,
                      ),
                    );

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
                    SizedBox(width: 4.0),
                    Text("Mettre à jour"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

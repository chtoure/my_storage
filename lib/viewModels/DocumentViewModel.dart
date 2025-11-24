import 'package:flutter/material.dart';
import 'package:my_storage/database/dao.dart';
import 'package:my_storage/models/document.dart';

class DocumentViewModel extends ChangeNotifier  {

  DaoDocument  model;
  List<Document> documents= [];


  String message="";
    bool isOk=false;

  DocumentViewModel({
    required this.model,
  }){
    this.getAll();
  }

  clerMessages(){
    this.message="";
    this.isOk=false;
    notifyListeners();
  }

  Future<void> create(Document doc) async{
    try {
      await this.model.createDoc(doc);
      this.message = "Document "+doc.title+" is successfuly created";
      this.isOk=true;
      notifyListeners();
    } catch (e) {
      print(e);
      this.message ="Document ${doc.title} isn't created";
    } finally {
        notifyListeners();
    }

  }

  Future<void> getAll() async{
    try {
       this.documents= await this.model.getAll();
       print("hhhhhhhhhhhhhhhhhhhh");
       print(this.documents.length);
    } catch (e) {
      print(e);
    } finally {
        notifyListeners();
    }

  }


  Future<void> delete(Document doc) async{
    try {
      await this.model.deleteDoc(doc.id ?? -1);
      this.message = "Document "+doc.title+" is successfuly deleted";
      this.isOk=true;
      this.getAll();
    } catch (e) {
      print(e);
      this.message ="Document ${doc.title} isn't deleted";
    } finally {
        notifyListeners();
    }

  }

  void update(Document doc) async {
  bool? result = await model.updateDocument(doc);
  if (result!=null) {
    isOk = true;
    message = "Document mis à jour avec succès !";
  } else {
    isOk = false;
    message = "Erreur lors de la mise à jour du document.";
  }
  notifyListeners();
}


}
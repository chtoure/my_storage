class Document {

  int? id;
  String title;
  String description;
  String filePath;
  String user;

  Document({
    required this.title,
    required this.filePath,
    required this.user,
    required this.description,
    this.id ,
  });

  static List<Document> seed5(){
    List<Document> documents = List.generate(5, (index){
      return Document(
        title: "Document $index",
        filePath: " ffff ",
        user: "Toure",
        description: "Description ................",
      );
    });

    return documents;
  }



  Map<String, Object?> toMap(){
    return {
      "id": this.id ,
      "title": this.title ,
      "description": this.description,
      "filePath": this.filePath ,
      "user": this.user,
    };
  }


   Map<String, Object?> toMap2(){
    return {
      "title": this.title ,
      "description": this.description,
      "filePath": this.filePath ,
      "user": this.user,
    };
  }



  // Recupere tous les documents depuis la base , apres on le convertit en une liste d'objet de document
  static List<Document> mapsToDocuments(List<Map<String, Object?>> documentsMaps){
    return [
      for(
        final {
          "id": id as int?,
          "title": title as String,
          "description": description as String,
          "filePath": filePath as String,
          "user": user as String,
        } in documentsMaps
      )
      Document(id: id, description: description ,title: title, filePath: filePath, user: user)
    ];
  }

  @override
  String toString() {
    return 'Doc{id: $id, title: $title, description: $description, filePath: $filePath, user: $user}';
  }


}
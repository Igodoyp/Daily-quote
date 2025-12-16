import '../../domain/entities/idea_entity.dart';

class IdeaModel extends IdeaEntity {
  IdeaModel({required String text, required String author}) 
      : super(text: text, author: author);

  // Factory: Una máquina que toma JSON (Map) y escupe un Objeto.
  factory IdeaModel.fromJson(Map<String, dynamic> json) {
    return IdeaModel(
      text: json['text'] ?? '',
      author: json['author'] ?? 'Desconocido',
    );
  }
}
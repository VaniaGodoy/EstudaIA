class Prova {

  int? id;

  String materia;
  String data;


  Prova({
    this.id,
    required this.materia,
    required this.data,
  });


  Map<String,dynamic> toMap(){

    return {

      'id': id,
      'materia': materia,
      'data': data,

    };

  }


  factory Prova.fromMap(
      Map<String,dynamic> map){

    return Prova(

      id: map['id'],
      materia: map['materia'],
      data: map['data'],

    );

  }

}
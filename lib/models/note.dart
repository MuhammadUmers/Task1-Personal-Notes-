class Note {
  final int? id;
  final String title;
  final String content;
  final String color;
  final String date;

  Note({this.id, required this.title, required this.content, required this.color, required this.date});

  Map<String, dynamic> toMap() {
    final map= {
      'id': id,
      'title': title,
      'content': content,
      'color': color,
      'date': date,
    };
    if(id !=null){
      map['id']=id;
    }
    return map;
  }

  static Note fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      color: map['color'],
      date: map['date'],
    );
  }
}

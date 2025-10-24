class Note {
  final int? id;
  final String title;
  final String description;
  final DateTime createdAt;

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(), // Never null if createdAt is required
    };
  }

  // Optional: factory fromMap
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : DateTime.now(),
    );
  }
}

// class Note {
//   final int? id;
//   final String title, description;
//   final DateTime createdAt;
//
//   Note({
//     this.id,
//     required this.title,
//     required this.description,
//     required this.createdAt,
//   });
//
//   Map<String, dynamic> toMap() {
//     return {'title': title, 'description': description, 'createdAt': createdAt.toString()};
//   }
//
//   factory Note.fromMap(Map<String, dynamic> map) {
//     return Note(
//       id: map['id'],
//       title: map['title'],
//       description: map['description'],
//       createdAt: map['createdAt'],
//     );
//   }
// }

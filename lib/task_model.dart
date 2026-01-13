class Task {
  String id;
  String title;
  String description;
  String priority;
  String? dueDate;
  bool isCompleted;
  String createdAt;
  String updatedAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    this.dueDate,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority,
      'dueDate': dueDate,
      'isCompleted': isCompleted ? 1 : 0,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      priority: map['priority'],
      dueDate: map['dueDate'],
      isCompleted: map['isCompleted'] == 1,
      createdAt: map['createdAt'],
      updatedAt: map['updatedAt'],
    );
  }
}

// class Task {
//   String id;
//   String title;
//   String description;
//   String? dueDate; // ISO string
//   String priority; // Rendah, Sedang, Tinggi
//   bool isCompleted;
//   String createdAt;
//   String updatedAt;

//   Task({
//     required this.id,
//     required this.title,
//     this.description = '',
//     this.dueDate,
//     this.priority = 'Rendah',
//     this.isCompleted = false,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'title': title,
//     'description': description,
//     'dueDate': dueDate,
//     'priority': priority,
//     'isCompleted': isCompleted,
//     'createdAt': createdAt,
//     'updatedAt': updatedAt,
//   };

//   factory Task.fromJson(Map<String, dynamic> json) => Task(
//     id: json['id'],
//     title: json['title'],
//     description: json['description'] ?? '',
//     dueDate: json['dueDate'],
//     priority: json['priority'] ?? 'Rendah',
//     isCompleted: json['isCompleted'] ?? false,
//     createdAt: json['createdAt'],
//     updatedAt: json['updatedAt'],
//   );
// }

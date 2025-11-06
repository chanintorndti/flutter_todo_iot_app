class Todo {
  final String? id;
  final DateTime? created_at;
  final String? todo_title;
  final String? todo_detail;
  final DateTime? updated_at;

  Todo({
    this.id,
    this.created_at,
    this.todo_title,
    this.todo_detail,
    this.updated_at,
  });

  //แปลงข้อมูลจาก Supabase มาใช้ใน App
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'] as String,
      created_at: DateTime.parse(map['created_at'] as String),
      todo_title: map['todo_title'] as String,
      todo_detail: map['todo_detail'] as String,
      updated_at: DateTime.parse(map['updated_at'] as String),
    );
  }

  //แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase (เพิ่มข้อมูล)
  Map<String, dynamic> toMapForAdd() {
    return {
      'todo_title': todo_title,
      'todo_detail': todo_detail,
    };
  }

  //แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase (แก้ไขข้อมูล)
  Map<String, dynamic> toMapForUpdate() {
    return {
      'todo_title': todo_title,
      'todo_detail': todo_detail,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}

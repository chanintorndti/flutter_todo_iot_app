import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app/models/todo.dart';
import 'package:flutter_todo_iot_app/services/supabase_service.dart';

class AddTodoUI extends StatefulWidget {
  const AddTodoUI({super.key});

  @override
  State<AddTodoUI> createState() => _AddTodoUIState();
}

class _AddTodoUIState extends State<AddTodoUI> {
  //สร้างออปเจ็กต์(ตัวแทน) ของคลาส SupabaseService
  final SupabaseService supabaseService = SupabaseService();

  //ตัวควบคุม TextField
  TextEditingController todoTitleCtrl = TextEditingController();
  TextEditingController todoDetailCtrl = TextEditingController();

  //เมธอดแสดง SnackBar สีแดง
  void showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red,
      ),
    );
  }

  //เมธอดแสดง SnackBar สีเขียว
  void showSnackBarOK(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 2, 45, 187),
        title: Text(
          'Todo APP',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 50.0,
          right: 50.0,
        ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 50),
              Image.asset(
                'assets/images/todo.png',
                width: 150.0,
                height: 150.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 25),
              Text(
                'เพิ่มงานที่ทำ',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 2, 45, 187),
                ),
              ),
              SizedBox(height: 25),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ชื่องาน',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(255, 2, 45, 187),
                  ),
                ),
              ),
              TextField(
                controller: todoTitleCtrl,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 2, 45, 187),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 2, 45, 187),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'รายละเอียดงาน',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(255, 2, 45, 187),
                  ),
                ),
              ),
              TextField(
                controller: todoDetailCtrl,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 2, 45, 187),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 2, 45, 187),
                    ),
                  ),
                ),
                maxLines: 5,
              ),
              SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: () async {
                  //โค้ดบันทึกข้อมูลไปยัง Supabase
                  //เริ่มจาก Validate UI
                  if (todoTitleCtrl.text.trim().length == 0) {
                    //หรือ if( todoTitleCtrl.text.trim().isEmpty){
                    showSnackBar('กรุณาป้อนชื่องาน....');
                  } else if (todoDetailCtrl.text.trim().isEmpty) {
                    showSnackBar('กรุณาป้อนรายละเอียดงาน....');
                  } else {
                    //เอาข้อมูลที่ป้อนส่งไปยัง Supabase ผ่านเมธอด addTodo ที่ SupabaseService
                    //1. แพ็กข้อมูล
                    Todo todo = Todo(
                      todo_title: todoTitleCtrl.text,
                      todo_detail: todoDetailCtrl.text,
                    );
                    //2. เอาข้อมูลที่แพ็กส่งไปยัง Supabase ผ่านเมธอด addTodo
                    bool result = await supabaseService.addTodo(todo);
                    if (result == true) {
                      showSnackBarOK('บันทึกสำเร็จ....');
                      Navigator.pop(context); //ย้อนกลับไปหน้า ShowAllTodo เมื่อบันทึกเสร็จ
                    } else {
                      showSnackBar('เกิดปัญหาในการบันทึกข้อมูล....');
                    }
                  }
                },
                icon: Icon(
                  Icons.save,
                  color: Colors.white,
                ),
                label: Text(
                  'บันทึก',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 2, 45, 187),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width, //กว้าง
                    50.0, //สูง
                  ),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () {
                  //โค้ดล้างข้อมูลที่ป้อน
                  todoTitleCtrl.clear(); //หรือ todoTitleCtrl.text = "";
                  todoDetailCtrl.clear();
                },
                icon: Icon(
                  Icons.clear,
                  color: Colors.white,
                ),
                label: Text(
                  'Clear All',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 231, 71, 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width, //กว้าง
                    50.0, //สูง
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

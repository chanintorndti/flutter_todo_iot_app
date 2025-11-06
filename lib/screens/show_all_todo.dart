// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app/models/todo.dart';
import 'package:flutter_todo_iot_app/screens/add_todo.dart';
import 'package:flutter_todo_iot_app/screens/update_delete_todo.dart';
import 'package:flutter_todo_iot_app/services/supabase_service.dart';

class ShowAllTodoUI extends StatefulWidget {
  const ShowAllTodoUI({super.key});

  @override
  State<ShowAllTodoUI> createState() => _ShowAllTodoUIState();
}

class _ShowAllTodoUIState extends State<ShowAllTodoUI> {
  //สร้างออปเจ็กต์(ตัวแทน) ของคลาส SupabaseService
  final SupabaseService supabaseService = SupabaseService();

  //สร้างตัวแปรเพื่อเก็บค่าข้อมูลที่ดึงมาจากตาราง todo_tb ใน Supabase
  late Future<List<Todo>> todo;

  //สร้างเมธอดสำหรับเรียกใช้เมธอดดึงข้อมูลจาก Supabase ผ่านเมธอด getTodo() ใน SupabaseService
  void getTodoAction() {
    setState(() {
      todo = supabaseService.getTodo(context);
    });
  }

  //เมธอดที่ทำงานทุกครั้งที่หน้าจอถูกแสดง
  @override
  void initState() {
    // TODO: implement initState
    //เรียกเมธอด getTodoAction ให้ทำงาน
    getTodoAction();

    super.initState();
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
      ),
      body: Center(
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
              'งานทั้งหมดที่ทำ',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 2, 45, 187),
              ),
            ),
            SizedBox(height: 50),
            Expanded(
              child: FutureBuilder<List<Todo>>(
                  future: todo,
                  builder: (context, snapshot) {
                    //ตรวจสอบข้อมูลจาก snapshot ว่าโหลดข้อมูลมาเรียบร้อยหรือยัง
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Color.fromARGB(255, 2, 45, 187),
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('พบปัญหาในการโหลดข้อมูล กรุณาลองใหม่อีกครั้ง'),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text('ไม่พบข้อมูลในฐานข้อมูล'),
                      );
                    }

                    //กรณีโหลดเรียบร้อยไม่พบปัญหาและมีข้อมูล จะเอาข้อมูลเก็บในตัวแปร และนำไปแสดงผล
                    final dataShow = snapshot.data!;

                    //นำข้อมูลในตัวแปรมาแสดงผล
                    return ListView.builder(
                      itemCount: dataShow.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(
                          left: 20.0,
                          right: 20.0,
                        ),
                        child: Card(
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UpdateDeleteTodoUI(
                                    todo: dataShow[index],
                                  ),
                                ),
                              ).then((value) => {
                                    getTodoAction(),
                                  });
                            },
                            leading: Image.asset(
                              'assets/images/todo.png',
                            ),
                            title: Text(
                              dataShow[index].todo_title!,
                            ),
                            subtitle: Text(
                              dataShow[index].todo_detail!,
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: Color.fromARGB(255, 2, 45, 187),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTodoUI(),
            ),
          ).then((value) => {
                getTodoAction(),
              });
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
        backgroundColor: Color.fromARGB(255, 2, 45, 187),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

//คลาสนี้เอาไว้เขียนโคัดการทำงานกับ Supabase (CRUD)
//C เพิ่ม R อ่าน U แก้ไข D ลบ

import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app/models/pm.dart';
import 'package:flutter_todo_iot_app/models/todo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  //สร้างออปเจ็กต์ (ตัวแทน) เพื่อทำงานกับ Supabase
  final SupabaseClient supabase = Supabase.instance.client;

  //สร้างตัวแปรเก็บชื่อตารางที่จะทำงานด้วยใน Supabase
  final String tableName = 'todo_tb';

  //สร้างเมธอดดึงข้อมูลทั้งหมดจากตาราง todo_tb ใน supabase ----
  Future<List<Todo>> getTodo(context) async {
    try {
      //ดึงข้อมูลจาก Supabase มาเก็บใน data
      final data = await supabase
          .from(tableName) //จากตาราง
          .select('*') //เอาคอลัมน์อะไรบ้าง
          .order('created_at', ascending: false); //เรียงจากมากไปน้อย

      //เอาข้อมูลใน data มาแปลงเป็น List<Todo> เพื่อเอาไปใช้งาน
      //แปลงข้อมูลจาก Supabase มาใช้ใน App
      final List<Todo> todo = data.map((e) => Todo.fromMap(e)).toList();

      //ส่งค่าผลการดึงข้อมูลไปใช้งาน ณ จุดเรียกใช้ getTodo()
      return todo;
    } catch (ex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'พบปัญหาในการดึงข้อมูล: $ex',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
      throw Exception('พบปัญหาในการดึงข้อมูล: $ex');
    }
  }

  //สร้างเมธอดเพิ่มข้อมูลลงจากตาราง todo_tb ใน supabase ----
  Future<bool> addTodo(Todo todo) async {
    //แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase (เพิ่มข้อมูล)
    final todoMap = todo.toMapForAdd();

    //ส่งข้อมูลไปยัง Supabase (เพิ่มข้อมูล)
    try {
      //ส่งไปบันทึก (เพิ่ม)
      await supabase.from('todo_tb').insert(todoMap);

      return true;
    } catch (ex) {
      print('พบปัญหาในการเพิ่มข้อมูล: $ex');
      return false;
    }
  }

  //สร้างเมธอดแก้ไขข้อมูลในจากตาราง todo_tb ใน supabase ----
  Future<bool> updateTodo(Todo todo) async {
    //แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase (แก้ไขข้อมูล)
    final todoMap = todo.toMapForUpdate();

    //ส่งข้อมูลไปยัง Supabase (แก้ไขข้อมูล)
    try {
      //ส่งไปบันทึก (แก้ไข)
      await supabase.from('todo_tb').update(todoMap).eq('id', todo.id!);

      return true;
    } catch (ex) {
      print('พบปัญหาในการแก้ไขข้อมูล: $ex');
      return false;
    }
  }

  //สร้างเมธอดลบข้อมูลออกจากตาราง todo_tb ใน supabase ----
  Future<bool> deleteTodo(Todo todo) async {
    try {
      //เวลาลบไม่ต้องส่งข้อมูล มีแต่เงื่อนไขในการลบคือ id
      await supabase.from('todo_tb').delete().eq('id', todo.id!);

      return true;
    } catch (ex) {
      print('พบปัญหาในการแก้ไขข้อมูล: $ex');
      return false;
    }
  }

  //-----------------------------------------

  //สร้างตัวแปรเก็บชื่อตารางที่จะทำงานด้วยใน Supabase
  final String tableName1 = 'pm_tb';

  Future<List<Pm>> getAllPm(context) async {
    try {
      final data = await supabase.from(tableName1).select('*').order('created_at', ascending: false);

      final List<Pm> pm = data.map((e) => Pm.fromMap(e)).toList();

      return pm;
    } catch (ex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'พบปัญหาในการดึงข้อมูล: $ex',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
      throw Exception('พบปัญหาในการดึงข้อมูล: $ex');
    }
  }
}

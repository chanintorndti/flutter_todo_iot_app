import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app/models/pm.dart';
import 'package:flutter_todo_iot_app/services/supabase_service.dart';

class ShowAllPmUI extends StatefulWidget {
  const ShowAllPmUI({super.key});

  @override
  State<ShowAllPmUI> createState() => _ShowAllPmUIState();
}

class _ShowAllPmUIState extends State<ShowAllPmUI> {
  final SupabaseService supabaseService = SupabaseService();

  late Future<List<Pm>> pm;

  void getAllPmAction() {
    setState(() {
      pm = supabaseService.getAllPm(context);
    });
  }

  //เมธอดที่ทำงานทุกครั้งที่หน้าจอถูกแสดง
  @override
  void initState() {
    getAllPmAction();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 2, 45, 187),
        title: Text(
          'PM APP',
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
              'assets/images/pmlogo.png',
              width: 150.0,
              height: 150.0,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 25),
            Text(
              'ALL PM DATA',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 2, 45, 187),
              ),
            ),
            SizedBox(height: 50),
            Expanded(
              child: FutureBuilder<List<Pm>>(
                  future: pm,
                  builder: (context, snapshot) {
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
                          child: Column(
                            children: [
                              Text(
                                'วันที่ ${dataShow[index].created_at!.day}/${dataShow[index].created_at!.month}/${dataShow[index].created_at!.year} ',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 2, 45, 187),
                                ),
                              ),
                              ListTile(
                                leading: Image.asset(
                                  dataShow[index].pm1! <= 50 ? 'assets/images/good.png' : 'assets/images/bad.png',
                                ),
                                title: Text(
                                  'PM sensor 1: ${dataShow[index].pm1!.toStringAsFixed(2)}',
                                ),
                                subtitle: Text(
                                  dataShow[index].pm1! <= 50 ? 'ไม่มีผลกระทบ' : 'เริ่มมีผลกระทบ',
                                ),
                              ),
                              SizedBox(height: 10),
                              ListTile(
                                leading: Image.asset(
                                  dataShow[index].pm2! <= 50 ? 'assets/images/good.png' : 'assets/images/bad.png',
                                ),
                                title: Text(
                                  'PM sensor 2: ${dataShow[index].pm2!.toStringAsFixed(2)}',
                                ),
                                subtitle: Text(
                                  dataShow[index].pm2! <= 50 ? 'ไม่มีผลกระทบ' : 'เริ่มมีผลกระทบ',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}

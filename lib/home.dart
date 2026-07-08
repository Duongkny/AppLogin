import 'package:dang_nhap/login.dart';
import 'package:dang_nhap/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:dang_nhap/home.dart';


class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        //Do bong cau AppBar
        elevation: 4,
        actions: [
          IconButton(onPressed:(){
            print('1');
          }
              , icon: Icon(Icons.search)),
          IconButton(onPressed: (){
            print('2');
          }, icon: Icon(Icons.abc))
        ],
        title: Text("Chương trình thử nghiệm",
          style: TextStyle(
              color: Colors.white
          ),
        ),
      ),
      body: Center(
        child: Column(
          children:[
            Row(
              children: [
                const SizedBox(height: 20,),
                const Icon(Icons.accessibility_sharp),
                const Icon(Icons.accessibility_sharp),
                const Icon(Icons.accessibility_sharp)
              ],
            ),
            Row(
              children: [
                const SizedBox(height: 20,),
                const Icon(Icons.accessibility_sharp),
                const Icon(Icons.accessibility_sharp),
                const Icon(Icons.accessibility_sharp)
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){},
          child:const Icon(Icons.phone)),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MyHome(),
              ),
            );
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LoginScreen(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Trang chủ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Cá nhân",
          ),
        ],
      ),
    );


  }}
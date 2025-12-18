import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bai1/myplace.dart';
import 'package:flutter_application_1/Bai2/myclassroom.dart';
import 'package:flutter_application_1/Bai3/Bt3.dart';
import 'package:flutter_application_1/Bai5/Counter.dart';
import 'package:flutter_application_1/Bai8/Form_DK.dart';
import 'package:flutter_application_1/Bai7/Form_DN.dart';
import 'package:flutter_application_1/Bai6/TimerCounter.dart';
import 'package:flutter_application_1/Bai4/change-color.dart';
import 'package:flutter_application_1/Bai10/detail_screen.dart';
import 'package:flutter_application_1/Bai10/home_screen.dart';
import 'package:flutter_application_1/menu.dart';
import 'package:flutter_application_1/Bai9/my_product.dart';

import 'package:flutter_application_1/Bai11/post_DN.dart';


void main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      initialRoute: '/menu',
      routes: {
        
        '/detail': (context) => DetailScreen(), // bai 10
        '/menu': (context) => const Menu(),
        '/bai1': (context) =>  Myplace(),
        '/bai2': (context) =>  MyClassroom(),
        '/bai3': (context) =>  MyBT3(),
        '/bai4': (context) =>  ChangeColor(),
        '/bai5': (context) =>  Counter(),
        '/bai6': (context) =>  TimerCounter(),
        '/bai7': (context) =>  FormDk(),
        '/bai8': (context) =>  FormDn(),
        '/bai9': (context) =>  MyProduct(),
        '/bai10': (context) => HomeScreen(),
        '/bai11': (context) => FormDn2(),
      },
      
      );
  } 

}


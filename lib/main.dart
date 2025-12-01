import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_proj/complaints_list.dart';
import 'package:flutter_proj/details_complaint.dart';
import 'package:flutter_proj/login.dart';
import 'package:flutter_proj/signup.dart';
import 'package:flutter_proj/test.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(DevicePreview(enabled: true, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: TestPage(),
    );
  }
}

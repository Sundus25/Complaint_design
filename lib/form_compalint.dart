import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_proj/dropDown.dart';
import 'package:flutter_proj/textFormField.dart';

class FormComplaint extends StatelessWidget {
  const FormComplaint({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> types = [];
    List<Map<String, String>> sections = [];

    TextEditingController description = TextEditingController();
    TextEditingController location = TextEditingController();
    types = [
      {"id": "1", "name": "خدمة عامة"},
      {"id": "2", "name": "بنية تحتية"},
      {"id": "3", "name": "حوادث"},
      {"id": "4", "name": "ملاحظة"},
    ];

    sections = [
      {"id": "1", "name": "قسم أول"},
      {"id": "2", "name": "قسم ثاني"},
      {"id": "3", "name": "قسم ثالث"},
    ];
    return Scaffold(
      body: Stack(
        children: [
          // الخلفية
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 71, 90, 71),
                  const Color.fromARGB(255, 81, 96, 81),
                  const Color.fromARGB(255, 0, 17, 8),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

           // الخلفية (صورة)
          // Container(
            
          //   decoration: BoxDecoration(
                
          //     color: Colors.black54,
          //     image: DecorationImage(
          //       colorFilter:ColorFilter.mode(Colors.black, BlendMode.colorDodge),
          //       image: AssetImage('assets/image2jpg.jpg'),
          //       fit: BoxFit.cover,
          //     ),
          //   ),
          // ),

          // الكونتينر المموه
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  width: 330,
                  height: 600,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15), // مهم جداً!
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Column(
                        // mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.only(right: 100),
                            child: Text(
                              "تقديم شكوى",
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 18),
                          Text(
                            "قم بتعبئة جميع الحقول ليتم تقديم الشكوى بنجاح",
                            style: TextStyle(color: Colors.white70),
                          ),
                          SizedBox(height: 25),

                          Padding(
                            padding: const EdgeInsets.only(left: 100),
                            child: DropdownButtonField(
                              label: 'نوع الشكوى',
                              options: types.map((e) => e['name']!).toList(),
                              onChanged: (String? value) {},
                              validator: (v) =>
                                  v == null ? 'الرجاء إختيار نوع الشكوى' : null,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.only(right: 100),
                            child: DropdownButtonField(
                              label: 'قسم الشكوى',
                              options: sections.map((e) => e['name']!).toList(),
                              onChanged: (String? value) {},
                              validator: (v) =>
                                  v == null ? 'الرجاء إختيار القسم' : null,
                            ),
                          ),

                          const SizedBox(height: 25),

                          CustomTextFormField(
                            controller: description,
                            label: 'وصف المشكلة',
                            width: 300,
                            maxLines: 4,
                          ),

                          const SizedBox(height: 35),
                          Padding(
                            padding: const EdgeInsets.only(left: 100),
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.4),
                                ),
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white.withOpacity(0.1),
                              ),
                              child: CustomTextFormField(
                                controller: location,
                                label: 'موقع الشكوى',
                                width: 300,
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          Padding(
                            padding: const EdgeInsets.only(right: 100),
                            child: Container(
                              height: 49,
                              width: 300,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.4),
                                ),
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white.withOpacity(0.1),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Icon(
                                    Icons.add,
                                    color: const Color.fromARGB(
                                      255,
                                      250,
                                      243,
                                      184,
                                    ),
                                    size: 22.5,
                                  ),
                                  Text(
                                  'إرفاق ملفات',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 40),

                          // زر الدخول
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                colors: [
                                  const Color.fromARGB(255, 250, 243, 184),
                                  Colors.green.shade100,
                                ],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'إرسال الشكوى',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 17, 8),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 40, left: 280),
            child: Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/image2jpg.jpg'),
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

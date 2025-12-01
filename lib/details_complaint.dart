import 'dart:ui';

import 'package:flutter/material.dart';

class DetailsComplaint extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: Stack(
            children: [
              Center(
                child: Container(
                  width: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/image6.jpg'),
                    ),
                  ),
                ),
              ),
      
              Center(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: Container(
                    width: 330,
                    height: 400,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15), // مهم جداً!
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
      
              Container(
                height: 57,
                decoration: BoxDecoration(
                  // color: const Color.fromARGB(255, 253, 250, 218),
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 250, 243, 184),
                      Colors.green.shade100,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/image2jpg.jpg'),
                          ),
                        ),
                      ),
                    ),
      
                    Text(
                      "تفاصيل الشكوى",
                      style: TextStyle(
                        color: const Color(0XFF05322d),
                        fontSize: 19.7,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
      
              Padding(
                padding: const EdgeInsets.only(top: 130, left: 15, right: 15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: const Color.fromARGB(255, 249, 227, 202),
                        ),
                        SizedBox(width: 2),
                        Text(
                          "جهة الشكوى :",
                          style: TextStyle(
                            color: const Color(0XFF05322d),
                            fontSize: 18.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
      
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            'بلدية الريف',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 130, 146, 130),
                              fontSize: 16.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                   
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: const Color.fromARGB(255, 249, 227, 202),
                        ),
                        SizedBox(width: 2),
                        Text(
                          "نوع الشكوى :",
                          style: TextStyle(
                            color: const Color(0XFF05322d),
                            fontSize: 18.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
      
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            'نظافة',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 130, 146, 130),
                              fontSize: 16.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 35),
                    
                    Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: const Color.fromARGB(255, 249, 227, 202),
                            size: 18.9,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'ريف دمشق',
                            style: TextStyle(
                              color: const Color(0XFF05322d),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 65),
                          Icon(
                            Icons.stairs,
                            color: const Color.fromARGB(255, 249, 227, 202),
                            size: 18.9,
                          ),
                          SizedBox(width: 5),
      
                          Text(
                            'قيد المعالجة',
                            style: TextStyle(
                              color: const Color(0XFF05322d),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 65),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: const Color.fromARGB(255, 249, 227, 202),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'الوصف',
                          style: TextStyle(
                            color: const Color(0XFF05322d),
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Container(
                        constraints: BoxConstraints(maxHeight: 135),
                        child: SingleChildScrollView(
                          child: Text(
                            'السادة مسؤولي النظافة في البلدية، الموضوع: شكوى بسبب تراكم النفاياتأتقدم بشكوى بسبب تراكم القمامة في حي اسم الحي أمام المنزل رقم رقم المنزل، مما سبب انتشار الروائح الكريهة والحشراتلذا أرجو التكرم بإرسال فريق نظافة لإزالة هذه التراكمات والحفاظ على الصحة العامة',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 130, 146, 130),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                     SizedBox(height: 55),
                       Row(
                         children: [
                           Icon(
                          Icons.star,
                          color: const Color.fromARGB(255, 249, 227, 202),
                        ),
                        SizedBox(width: 5),
                           Text(
                              'المرفقات',
                              style: TextStyle(
                                color: const Color(0XFF05322d),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                         ],
                       ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

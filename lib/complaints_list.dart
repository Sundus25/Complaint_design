import 'dart:ui';

import 'package:flutter/material.dart';

class ListOfComplaints extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List myCamps = ['خدمة عامة', 'بنية تحتية', 'حوادث', 'ملاحظة'];

    final direction = List<bool>.generate(myCamps.length, (i) => i.isEven);
    return SafeArea(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Color.fromARGB(255, 223, 219, 176).withOpacity(0.8),
            shadowColor: Color.fromARGB(255, 253, 250, 218),
            elevation: 10,
            leading: Padding(
              padding: const EdgeInsets.all(6),
              child: Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/image2jpg.jpg'),
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            title: Text(
              "الشكاوي الخاصة بي",
              style: TextStyle(
                color: const Color(0XFF05322d),
                fontSize: 19.7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: Stack(
            children: [

              Row(
                children: [
               Padding(
              padding: const EdgeInsets.all(6),
              child: Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/image2jpg.jpg'),
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),

             Text(
              "الشكاوي الخاصة بي",
              style: TextStyle(
                color: const Color(0XFF05322d),
                fontSize: 19.7,
                fontWeight: FontWeight.w500,
              ),
            ),


                ],
              ),
             
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 71, 90, 71),
                      const Color.fromARGB(255, 81, 96, 81),
                      // const Color(0XFF05322d),
                      const Color.fromARGB(255, 0, 17, 8),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
      
              //   //  decoration: BoxDecoration(
      
              //   //     color: Colors.black54,
              //   //     image: DecorationImage(
              //   //       colorFilter:ColorFilter.mode(Colors.black, BlendMode.colorDodge),
              //   //       image: AssetImage('assets/image7.png'),
              //   //       fit: BoxFit.cover,
              //   //     ),
              //   //   ),
              //   // child: 
              ),
              // Center(
              //    child: Container(
              //     height: 200,
                               
              //     decoration: BoxDecoration(
                    
              //       image: DecorationImage(
                     
              //         image: AssetImage('assets/image7.png'),
              //         fit: BoxFit.cover,
              //       ),
              //     ),
              //                ),
              //  ),
      
              //    BackdropFilter(
              //     filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
              //      child: Container(
              //       color: Colors.black.withOpacity(0.2),
                               
              //      ),
              //    ),
      
              Column(
                  children: [
                    // Padding(
                    //   padding: EdgeInsets.only(left: 125, top: 20),
                    //   child: Row(
                    //     children: [
                    //       Text(
                    //         "الشكاوي الخاصة بي",
                    //         style: TextStyle(
                    //           color: const Color.fromARGB(255, 253, 250, 218),
                    //           fontSize: 19.7,
                    //           fontWeight: FontWeight.w500,
                    //         ),
                    //       ),
                    //       SizedBox(width: 19),
                    //       Container(
                    //         height: 52,
                    //         width: 52,
                    //         decoration: BoxDecoration(
                    //           image: DecorationImage(
                    //             image: AssetImage('assets/image2jpg.jpg'),
                    //           ),
                    //           shape: BoxShape.circle,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    SizedBox(height: 50),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: SizedBox(
                          height: 600,
                          child: ListView.builder(
                            itemCount: myCamps.length,
                            itemBuilder: (context, index) {
                              bool isRight = direction[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 200,
                                  height: 210,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(25),
                                    color: const Color.fromARGB(
                                      255,
                                      253,
                                      250,
                                      218,
                                    ).withOpacity(0.15), // مهم جداً!
                                
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        alignment: Alignment.center,
                                        height: 43,
                                                                             
                                        decoration: BoxDecoration(
                                          color: const Color(0XFF05322d),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          '15',
                                          style: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              253,
                                              250,
                                              218,
                                            ),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 15),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 17),
                                        child: Row(
                                          children: [
                                            Text(
                                              'الجهة :',
                                              style: TextStyle(
                                                color: const Color.fromARGB(
                                                  255,
                                                  253,
                                                  250,
                                                  218,
                                                ),
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              'بلدية الريف',
                                              style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 18),
                                        child: Row(
                                          children: [
                                            Text(
                                              'النوع :',
                                              style: TextStyle(
                                                color: const Color.fromARGB(
                                                  255,
                                                  253,
                                                  250,
                                                  218,
                                                ),
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              'نظافة',
                                              style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                
                                      SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 15),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.location_on,
                                              color: const Color(0XFF05322d),
                                              size: 18.9,
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              'ريف دمشق',
                                              style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                
                                      SizedBox(height: 15),
                                      Container(
                                        alignment: Alignment.center,
                                        height: 35,
                                        width: 90,
                                        decoration: BoxDecoration(
                                          color: const Color(0XFF05322d),
                                          borderRadius: BorderRadius.circular(
                                            150,
                                          ),
                                        ),
                                        child: Text(
                                          'قيد المعالجة',
                                          style: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              253,
                                              250,
                                              218,
                                            ),
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Divider(
                                        color: const Color(0XFF05322d),
                                        height: 6,
                                        indent: 75,
                                        endIndent: 75,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              //  Center(
              //    child: Container(
              //     height: 200,
                
              //     decoration: BoxDecoration(
                    
              //       image: DecorationImage(
                     
              //         image: AssetImage('assets/image7.png'),
              //         fit: BoxFit.cover,
              //       ),
              //     ),
              //                ),
              //  ),
            ],
          ),
        ),
      ),
    );
  }
}

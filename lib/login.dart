// import 'dart:ui';
// import 'package:flutter/material.dart';

// class BlurContainerExample extends StatelessWidget {
//   const BlurContainerExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade300,
//       body: Center(
//         child: Stack(
//           children: [
//             // الخلفية
//             Container(
//               width: 300,
//               height: 500,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.blue.shade900,
//                     Colors.purple.shade700,
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: BorderRadius.circular(40),
//               ),
//             ),

//             // بلور فوق الخلفية
//             ClipRRect(
//               borderRadius: BorderRadius.circular(40),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(
//                   sigmaX: 20,
//                   sigmaY: 20,
//                 ),
//                 child: Container(
//                   width: 300,
//                   height: 500,

//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(40),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.2),
//                       width: 1.5,
//                     ),
//                   ),

//                   // المحتوى
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.touch_app, color: Colors.white, size: 40),
//                         SizedBox(height: 15),
//                         Text(
//                           "Watching Stories",
//                           style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           "You can use these gestures to control playback.",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.white70),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'dart:ui';
// import 'package:flutter/material.dart';

// class SmallBlurContainer extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 250, 239, 206),
//       body: Stack(
//         children: [
//           Image.asset('assets/photo_2025-08-15_10-48-38.jpg',fit: BoxFit.fill),
//           Column(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(20), // شكل الحواف
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
//                   child: Container(
//                     padding: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15), // بدون لون نهائياً
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.3), // إطار خفيف
//                         width: 1,
//                       ),
//                     ),
//                     child: Text(
//                       "Pause and Seek",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),

//               ClipRRect(
//                 borderRadius: BorderRadius.circular(40),
//                 child: BackdropFilter(
//                   blendMode: BlendMode.srcOver,
//                   filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
//                   child: Container(
//                     width: 300,
//                     height: 120,

//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(40),

//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.3),
//                         width: 1.5,
//                       ),
//                     ),
//                     child: BackdropFilter(
//                       blendMode: BlendMode.srcOver,
//                       filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';

class FrostedGlassLogin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
         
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

        
          // Container(
          //   decoration: BoxDecoration(
          //     color: Colors.black54,
          //     image: DecorationImage(
          //       image: AssetImage('assets/image5.jpg'),
          //       fit: BoxFit.cover,
          //     ),
          //   ),
          // ),

        
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  width: 330,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15), // مهم جداً!
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 15),
                        Text(
                          "تسجيل الدخول",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "أهلاً بك، قم بتسجيل الدخول إلى حسابك",
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 20),
                    
                        // TextField مثال واحد
                        _buildField("إيميل أو رقم الموبايل", Icons.email),
                    
                        SizedBox(height: 15),
                        _buildField("كلمة السر", Icons.lock),
                    
                        SizedBox(height: 50),
                    
                       
                    
                        
                    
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
                          "سجل دخول",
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

          Padding(
            padding: EdgeInsets.only(top: 159, left: 145),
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

  // دالة لتصيير الـ TextField بشكله المموه
  Widget _buildField(String hint, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: TextStyle(color: Colors.white70,fontSize: 13.5),
              ),
            ),
          ),
          Icon(icon, color: Colors.white70,size: 22.5,),
        ],
      ),
    );
  }
}

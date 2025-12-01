import 'dart:ui';
import 'package:flutter/material.dart';

class FrostedGlassSignUp extends StatelessWidget {
  const FrostedGlassSignUp({super.key});

  @override
  Widget build(BuildContext context) {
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
          //       image: AssetImage('assets/image5.jpg'),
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
                          "إنشاء حساب",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "أهلاً بك ، قم بإنشاء حسابك الآن",
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 20),
                    
                        // TextField مثال واحد
                      
                         _buildField("اسم المستخدم", Icons.person),
                         SizedBox(height: 15),
                         _buildField("إيميل أو رقم الموبايل", Icons.email),
                         SizedBox(height: 15),
                         _buildField("كلمة السر", Icons.lock),
                         SizedBox(height: 15),
                         _buildField("تأكيد كلمة السر", Icons.lock),

                    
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
                              "إنشاء حساب",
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
            padding: EdgeInsets.only(top: 100, left: 145),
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
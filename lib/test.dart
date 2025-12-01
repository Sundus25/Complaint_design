import 'package:flutter/material.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
         
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/image11.jpg"),fit: BoxFit.cover)
            ),
          
          ),
           Row(
             children: [
               Padding(
                 padding: const EdgeInsets.only(top: 95),
                 child: Image.asset("assets/image7.png",height: 60,width: 140,),
               ),

               
             ],
           ),
            
        ],
      ),
    );
  }
}
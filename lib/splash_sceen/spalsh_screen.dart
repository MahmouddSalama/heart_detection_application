import 'package:flutter/material.dart';
import 'package:heart/auth_screens/signup_screen.dart';
import 'package:heart/constants/colors.dart';
import 'package:heart/constants/get_size.dart';

import '../widgets/custome_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Column(
        children: [
          SizedBox(height: GetSize.getHight(context)*0.20,),
          Container(
            alignment: Alignment.bottomCenter,
            width: GetSize.getWidth(context),
            height: GetSize.getHight(context)*.3,
            child: Image.asset("assets/images/heart.png",fit: BoxFit.cover),
          ),
          SizedBox(height: GetSize.getHight(context)*0.15,),
          Container(
            alignment: Alignment.bottomCenter,
            width: GetSize.getWidth(context),
            height: GetSize.getHight(context)*.35,
            decoration: BoxDecoration(
              color: Kwhite,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(30),
                topLeft: Radius.circular(30)
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 30),
                Text("Check your heart",style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                ),),
                SizedBox(height: 10),
                Text("Our app predicts heart disease risk factors for proactive health management.",style: TextStyle(
                    fontSize: 11,
                    color: Colors.black
                ),),
                Spacer(),
                CustomeButton(
                  text: 'GET STARTED',
                  ontab: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx){
                      return SignUpScreen();
                    }));
                  },
                ),
                SizedBox(height: 30)
              ],
            ),
          )
        ],
      ),
    );
  }
}


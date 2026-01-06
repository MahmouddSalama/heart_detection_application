import 'package:flutter/material.dart';
import 'package:heart/auth_screens/login_screen.dart';
import 'package:heart/constants/colors.dart';
import 'package:heart/models/user_model.dart';
import 'package:heart/widgets/custome_button.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../constants/get_size.dart';
import '../home_screen/home_screen.dart';
import '../services/auth_services.dart';
import '../widgets/custome_text_filed.dart';
import '../widgets/register_row.dart';
class SignUpScreen extends StatefulWidget {


   SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController nameC = TextEditingController();

  TextEditingController emailC = TextEditingController();

  TextEditingController passC = TextEditingController();

  bool isloading=false;
  String? e;
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameC.dispose();
    emailC.dispose();
    passC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: KprimaryColor,
      body: ModalProgressHUD(
        inAsyncCall: isloading,
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
            children: [
              SizedBox(height: GetSize.getHight(context)*0.1,),
              Container(
                alignment: Alignment.bottomCenter,
                width: GetSize.getWidth(context),
                height: GetSize.getHight(context)*.3,
                child: Image.asset("assets/images/heart.png",fit: BoxFit.cover),
              ),
              Text("Sign Up",style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w600,
              ),),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustumeTextField(
                  textEditingController: nameC,
                  validetor: (v){
                    if (v.isEmpty) {
                      return 'Please enter an email address';
                    }

                    return null;
                  },
                  ispass: false,
                  labelText: 'Name',
                  hint: 'john',
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustumeTextField(
                  textEditingController: emailC,
                  validetor: (v){
                    if (v.isEmpty) {
                      return 'Please enter an email address';
                    }
                    if (!RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$')
                        .hasMatch(v)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                  ispass: false,
                  labelText: 'Email',
                  hint: 'email@gmail.com',
                ),

              ),
      Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustumeTextField(
              textEditingController: passC,
              validetor: (v){
                if (v.toString().isEmpty){
                  return "enter valid data";
                }
              },
              ispass: true,
              labelText: 'password',
              hint: '***********',
            ),),
              SizedBox(height: 50),
              CustomeButton(ontab: (){
                UserModel user= UserModel(name: nameC.text.toString().trim(), password: passC.text, email: emailC.text);
                register(userModel: user);
                // Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx){
                //   return HomeScreen();
                // }));
              }, text: 'Sign UP'),
              SizedBox(height: 60),
              RegisterRow(screen: LoginScreen(),text1: 'Already have an account? ',text2: 'Log in',)
            ],
            ),
          ),
        ),
      ),
    );
  }

  void register({userModel}) async {
    print(emailC.text);
    if (formKey.currentState!.validate()) {
      isloading = true;
      setState(() {});
      await Auth.register(userModel: userModel, ctx: context);
      isloading = false;
      setState(() {});
    }
  }
}

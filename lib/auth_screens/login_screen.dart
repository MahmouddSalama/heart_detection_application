import 'package:flutter/material.dart';
import 'package:heart/auth_screens/resetpassword.dart';
import 'package:heart/auth_screens/signup_screen.dart';
import 'package:heart/constants/colors.dart';
import 'package:heart/home_screen/home_screen.dart';
import 'package:heart/widgets/custome_button.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../constants/get_size.dart';
import '../services/auth_services.dart';
import '../widgets/custome_text_filed.dart';
import '../widgets/register_row.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isloading=false;
  TextEditingController nameC = TextEditingController();

  TextEditingController emailC = TextEditingController();

  TextEditingController passC = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailC.dispose();
    passC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: KprimaryColor,
        body: ModalProgressHUD(
          inAsyncCall: isloading,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: GetSize.getHight(context) * 0.1,
                  ),
                  Container(
                    alignment: Alignment.bottomCenter,
                    width: GetSize.getWidth(context),
                    height: GetSize.getHight(context) * .3,
                    child: Image.asset("assets/images/heart.png",
                        fit: BoxFit.cover),
                  ),
                  Text(
                    "Log in",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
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
                  SizedBox(height: 5),
                  RegisterRow(
                      text1: 'Forget password ? ',
                      text2: 'Rest',
                      screen: ResetPassword()),
                  SizedBox(height: 50),
                  CustomeButton(
                      ontab: () {
                        login();
                      },
                      text: 'Log In'),
                  SizedBox(height: 60),
                  RegisterRow(
                    screen: SignUpScreen(),
                    text1: 'Don’t have an account?  ',
                    text2: 'sign up',
                  )
                ],
              ),
            ),
          ),
        ));
  }
  void login() async{
    print("login");

    if (formKey.currentState!.validate()){
      isloading = true;
      setState(() {});
      await Auth.login(email: emailC.text, pass: passC.text, ctx: context);
      isloading = false;
      setState(() {});
    }
  }
}

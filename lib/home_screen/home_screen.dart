import 'package:flutter/material.dart';
import 'package:heart/constants/colors.dart';
import 'package:heart/models/form_model.dart';
import 'package:heart/services/ai_servise.dart';
import 'package:heart/widgets/custome_button.dart';

import '../widgets/custome_text_filed.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController male = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController BPMeds = TextEditingController();
  TextEditingController prevalentHyp = TextEditingController();
  TextEditingController diabetes = TextEditingController();
  TextEditingController totChol = TextEditingController();
  TextEditingController sysBP = TextEditingController();
  TextEditingController diaBP = TextEditingController();
  TextEditingController BMI = TextEditingController();
  TextEditingController glucose = TextEditingController();
  String res="";

  @override
  void dispose() {
    // Dispose of each TextEditingController
    male.dispose();
    age.dispose();
    BPMeds.dispose();
    prevalentHyp.dispose();
    diabetes.dispose();
    totChol.dispose();
    sysBP.dispose();
    diaBP.dispose();
    BMI.dispose();
    glucose.dispose();

    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 60),
              CustumeTextField(
                textEditingController: male,
                ispass: false,
                textInputType: TextInputType.text,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'Gender',
                hint: 'male',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: age,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'Age',
                hint: '30',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: BPMeds,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'BPMeds',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: prevalentHyp,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'prevalentHyp',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: diabetes,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'Diabetes',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: totChol,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'totChol',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: sysBP,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'sysBP',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: diaBP,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'diaBP',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: BMI,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'BMI',
              ),
              SizedBox(height: 15),
              CustumeTextField(
                textEditingController: glucose,
                ispass: false,
                textInputType: TextInputType.number,
                validetor: (v) {
                  if (v.toString().isEmpty) {
                    return 'Enter valid value';
                  }
                },
                labelText: 'glucose',
              ),

              SizedBox(height: 15),

              CustomeButton(
                  ontab: () {
                    FormModel formModel = FormModel(
                      male: male.text == 'male' ? 1 : 0,
                      age: int.parse(age.text),
                      BPMeds: double.parse(BPMeds.text),
                      prevalentHyp: double.parse(prevalentHyp.text),
                      diabetes: double.parse(diabetes.text),
                      totChol: double.parse(totChol.text),
                      sysBP: double.parse(sysBP.text),
                      diaBP: double.parse(diaBP.text),
                      BMI: double.parse(BMI.text),
                      glucose: double.parse(glucose.text),
                    );


                   print(formModel);
                    setState(() {});
                    showDialog<void>(
                      context: context,
                      barrierDismissible: false, // user must tap button!
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Result'),
                          content:  SingleChildScrollView(
                            child: FutureBuilder<Map<String, dynamic>>(
                                future: AiServices.sendData2(formModel),
                                builder: (ctx, AsyncSnapshot<Map<String, dynamic>> snap) {
                                  if (snap.hasData) {
                                    print(snap.data);
                                    if (snap.data!['res'] == '1') {
                                      return Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                              backgroundColor: Color(0xffDB3326), radius: 7),
                                          SizedBox(width: 10),
                                          Text(
                                              'The prediction value for heart disease is Yes'),
                                        ],
                                      );
                                    } else {
                                      return Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                              backgroundColor: Color(0xffC4A899), radius: 7),
                                          SizedBox(height: 10),
                                          Text(
                                              'The prediction value for heart disease is No'),
                                        ],
                                      );
                                    }
                                  } else {
                                    return CircularProgressIndicator(
                                      color: KbuttonColor,
                                    );
                                  }
                                })
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('OK'),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );

                  },
                  text: 'Predict'),
              SizedBox(height: 7),

            ],
          ),
        ),
      ),
    );
  }
}

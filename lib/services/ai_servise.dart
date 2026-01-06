import 'package:heart/models/form_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
class AiServices{
 static Future <Map<String, dynamic>> sendData2(FormModel formModel)async{
    var data = {
      'male':formModel.male,
      'age':formModel.age,
      'BPMeds':formModel.BPMeds,
      'prevalentHyp':formModel.prevalentHyp,
      'diabetes':formModel.diabetes,
      'totChol':formModel.totChol,
      'sysBP':formModel.sysBP,
      'diaBP':formModel.diaBP,
      'BMI':formModel.BMI,
      'glucose':formModel.glucose,
    };

    String body = json.encode(data);
    print(body);
    http.Response response = await http
        .post(Uri.parse('http://192.168.1.6:5000/predict'), body: body, headers: {
      'Content-Type': 'application/json' // Set Content-Type to application/json
    },);
    print(response.body);
    Map<String, dynamic> map= await jsonDecode(response.body);
    print("object");
    print(map);
    return map as Map<String, dynamic> ;
  }
}
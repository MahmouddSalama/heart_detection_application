import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:heart/constants/colors.dart';

import '../constants/get_size.dart';




class CustumeTextField extends StatefulWidget {

  CustumeTextField({
    this.visibility=true,
    this.textEditingController,
    this.enabled = true,
    this.prefixIcon,
    this.hint,
    this.onchange,
    required this.validetor,
    required this.ispass,
    this.labelText,
    this.textInputType=TextInputType.text,
    this.enable,
  });

  String? hint;
  String? labelText;
  bool? enable;
  TextInputType textInputType;
  Function(String)? onchange;
  final String? Function(dynamic value) validetor;
  bool ispass = true;
  bool visibility;
  Widget? prefixIcon;
  bool enabled;
  TextEditingController? textEditingController;


  @override
  State<CustumeTextField> createState() => _CustumeTextFieldState();
}

class _CustumeTextFieldState extends State<CustumeTextField> {

  @override
  Widget build(BuildContext context) {
    if(widget.ispass){
      widget.visibility=false;
    }
    else
      widget.visibility=true;
    return Container(
      
      decoration: BoxDecoration(
        color: Kwhite,
        borderRadius: BorderRadius.circular(13)
      ),
      width: GetSize.getWidth(context)*.9,
      height: 50,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextFormField(
          style: const TextStyle(
              color: Colors.black
          ),
          keyboardType:widget.textInputType,
          controller:widget.textEditingController,
          validator: (v) => widget.validetor(v),
          onChanged: widget.onchange,
          enabled: widget.enable,
          //obscureText: widget.visibility,
          decoration: InputDecoration(
              enabled: widget.enabled,
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.ispass ? IconButton(
                  icon: widget.visibility ? const Icon(Icons.visibility) : const Icon(
                      Icons.visibility_off), onPressed: () {
                widget.visibility = !widget.visibility;
                setState(() {});
              }) : null,
              hintText: widget.hint,
              labelText: widget.labelText,
              labelStyle: const TextStyle(
                  color: KbuttonColor
              ),
              hintStyle: const TextStyle(
                  color: Colors.black38
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Colors.white
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              errorBorder: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    style: BorderStyle.solid,
                    color: Colors.red,
                  )
              )
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class InputTextField extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isPassword;
  final TextEditingController controller;
  final FocusNode focusNode;
  final Function(String) onsubmitted;
  final FormFieldValidator validation;
  final TextInputType keyboardinput;

  const InputTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    required this.focusNode,
    required this.validation,
    required this.onsubmitted,
    this.keyboardinput=TextInputType.text
  });

  @override
  State<InputTextField> createState() => _InputTextFieldState();
}

class _InputTextFieldState extends State<InputTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    print("Input build");
    return TextFormField(
      validator: widget.validation,
      controller: widget.controller,
      focusNode:widget.focusNode,
      keyboardType: widget.keyboardinput,
      onFieldSubmitted: widget.onsubmitted,
      obscureText: widget.isPassword ? _obscureText : false,
      style: TextStyle(
        color: Theme.of(context).textTheme.bodyLarge?.color,
        decoration: TextDecoration.none,
      ),
      decoration: InputDecoration(
        label: Text(widget.label,style: TextStyle(color: Colors.black),),
        prefixIcon: Icon(widget.icon),
        // hintText: widget.textHint,
        suffixIcon: widget.isPassword
            ? IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        )
            : null,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.black),
          ),

        fillColor: Colors.grey.shade100,
        hintStyle: TextStyle(color: Colors.grey),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),

      ),
    );
  }
}

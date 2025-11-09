import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomPassword extends StatefulWidget {
  final TextEditingController controller;
  final bool setPassword;

  const CustomPassword({
    super.key,
    required this.controller,
    this.setPassword = false,
  });

  @override
  State<CustomPassword> createState() => _CustomPasswordState();
}

class _CustomPasswordState extends State<CustomPassword> {
  bool _obscureText = true;

  void _toggleObscure() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      validator: (value) {
        if (widget.setPassword && (value == null || value.trim().isEmpty)) {
          return 'Password is required';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: "Enter password",
        hintStyle: TextStyle(color: Colors.grey[600]),
        filled: true,
        fillColor: const Color(0xFFF4F6FA),
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1.2),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? PhosphorIconsLight.eyeSlash : PhosphorIconsLight.eye,
            color: Colors.grey,
          ),
          onPressed: _toggleObscure,
        ),
      ),
    );
  }
}

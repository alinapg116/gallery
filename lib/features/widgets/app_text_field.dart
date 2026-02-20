import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String hintText;
  final Widget suffixIcon;
  final bool obscureText;
  final bool isRequired;

  const AppTextField({
    super.key,
    required this.controller,
    required this.keyboardType,
    required this.hintText,
    required this.suffixIcon,
    this.obscureText = false,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 9,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 10),
          child: SizedBox(
            width: 25,
            height: 25,
            child: FittedBox(
              fit: BoxFit.contain,
              child: suffixIcon,
            ),
          ),
        ),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 36,
          minHeight: 36,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFB3B3B3),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFB3B3B3),
            width: 1,
          ),
        ),
        hint: isRequired
            ? RichText(
                text: TextSpan(
                  text: hintText,
                  style: const TextStyle(
                    color: Color(0xFFB3B3B3),
                    fontSize: 16,
                    fontWeight: FontWeight.w400
                  ),
                  children: const [
                    TextSpan(
                      text: ' *',
                      style: TextStyle(
                        color: Color(0xFFCF497E),
                      ),
                    ),
                  ],
                ),
              )
            : Text(
                hintText,
                style: const TextStyle(
                  color: Color(0xFFB3B3B3),
                  fontSize: 14,
                ),
              ),
      ),
    );
  }
}

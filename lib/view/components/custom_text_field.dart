import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final IconData? suffixIcon;
  final void Function()? onSuffixTap;
  final bool isObscure;
  final TextEditingController? textFieldController;
  final bool isNumberInput;

  const CustomTextField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.onSuffixTap,
    this.isObscure = false,
    this.isNumberInput = false,
    this.textFieldController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: textFieldController,
        keyboardType: isNumberInput ? TextInputType.number : TextInputType.text,
        obscureText: isObscure,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.black45,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          suffixIcon: suffixIcon != null
              ? InkWell(
            onTap: onSuffixTap,
            child: Icon(
              suffixIcon,
              color: Colors.grey,
              size: 20,
            ),
          )
              : null,
        ),
      ),
    );
  }
}
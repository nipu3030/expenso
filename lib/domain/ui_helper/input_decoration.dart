import 'package:flutter/material.dart';

InputDecoration mFiedlDecor({
  required String hint,
  required String labelText,
  bool isPassField = false,
  bool isPassVisible = false,
  VoidCallback? callBack,
}) {
  return InputDecoration(
    fillColor: Colors.white,
    filled: true,
    hintText: hint,
    labelText: labelText,
    suffixIcon: isPassField ? IconButton(
        onPressed: callBack,
        icon: Icon(isPassVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined)) : null,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(21)
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(21),
      borderSide: BorderSide(
        color: Colors.pink.shade200,
        width: 2
      ),
    ),
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2),
      borderRadius: BorderRadius.circular(21)
    )
  );
}

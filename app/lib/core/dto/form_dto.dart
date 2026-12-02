// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

class FormDto {
  final TextEditingController controller;
  final TextInputType type;
  final TextInputAction? action;
  final FormFieldValidator<String>? validator;
  final String labelText;
  final IconData prefixIcon;
  final String? autofillHints;
  final Widget? suffixIcon;
  final bool? obscureText;
  final Function(dynamic)? onFieldSubmitted;

  FormDto({
    required this.controller,
    required this.type,
    this.action,
    this.validator,
    required this.labelText,
    required this.prefixIcon,
    this.autofillHints,
    this.suffixIcon,
    this.obscureText,
    this.onFieldSubmitted,
  });
}

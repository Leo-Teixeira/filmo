import 'package:filmo/core/dto/form_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FormWidget extends ConsumerWidget {
  const FormWidget({super.key, required this.dto});

  final FormDto dto;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        TextFormField(
          controller: dto.controller,
          decoration: InputDecoration(
            labelText: dto.labelText,
            prefixIcon: Icon(dto.prefixIcon),
          ),
          keyboardType: dto.type,
          autofillHints: dto.autofillHints != null
              ? [dto.autofillHints!]
              : null,
          textInputAction: dto.action,
          validator: dto.validator,
          obscureText: dto.obscureText ?? false,
          onFieldSubmitted: dto.onFieldSubmitted,
        ),
      ],
    );
  }
}

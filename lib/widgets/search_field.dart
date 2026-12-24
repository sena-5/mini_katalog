// Yönerge material.dart kullanımını istiyor (ekstra paket yok).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Ürün arama kutusu.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      decoration: const InputDecoration(
        hintText: 'Ürün ara',
        prefixIcon: Icon(Icons.search),
      ),
    );
  }
}

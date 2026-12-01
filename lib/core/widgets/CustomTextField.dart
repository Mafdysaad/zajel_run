import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String title;
  final IconData icon;
  final IconData? suffixIcon;
  final TextInputType? keyboardtype;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.suffixIcon,
    required this.title,
    required this.icon,
    required this.keyboardtype,
    required this.controller,
    required this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();

    focusNode = FocusNode();
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  bool show = true;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        focusNode: focusNode,
        obscureText: widget.suffixIcon != null ? show : false,
        keyboardType: widget.keyboardtype,
        decoration: InputDecoration(
          helperText: ' ',
          errorStyle: const TextStyle(
            color: Colors.red,
            fontSize: 12,
            height: 1,
          ),
          labelText: widget.title,
          suffixIcon: InkWell(
            child: Icon(widget.suffixIcon),
            onTap: () {
              setState(() {
                show = !show;
              });
            },
          ),
          prefixIcon: Icon(widget.icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.blue, width: 1.5),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String title;
  final IconData icon;
  final IconData? suffixIcon;
  final TextInputType? keyboardtype;

  const CustomTextField({
    super.key,
    this.suffixIcon,
    required this.title,
    required this.icon,
    required this.keyboardtype,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final TextEditingController controller;
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  bool show = true;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 65,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        obscureText: widget.suffixIcon != null ? show : false,
        keyboardType: widget.keyboardtype,
        decoration: InputDecoration(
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

import 'package:enchant/constants/colors.dart';
import 'package:material_ui/material_ui.dart';

class MyCustomTextField extends StatelessWidget {
  final bool obscureText;
  final String hintText;
  final TextEditingController controller;
  final bool enableSuggestions;
  final FocusNode? focusNode;
  final void Function(String)? onChange;
  final bool readOnly;
  final String? text;
  const MyCustomTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.controller,
    required this.enableSuggestions,
    this.focusNode,
    this.onChange,
    this.text,
    required this.readOnly,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: TextFormField(
        style: TextStyle(
          color: tertiary,
          fontSize: 16,
          fontFamily: "Minecraft"
        ),
        controller: controller,
        focusNode: focusNode,
        enableInteractiveSelection: false,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.green,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.white70,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          fillColor: secondary,
          filled: true,
          hintText: hintText,
          hintFadeDuration: Duration(milliseconds: 700),
          hintStyle: TextStyle(color: primary),
          labelText: text,
          alignLabelWithHint: true,
        ),
        obscureText: obscureText,
        enableSuggestions: enableSuggestions,
        textAlign: TextAlign.center,
        cursorColor: tertiary,
        maxLines: 10,
        textInputAction: TextInputAction.newline,
        keyboardType: TextInputType.multiline,
        onChanged: onChange,
        readOnly: readOnly,
      ),
    );
  }
}
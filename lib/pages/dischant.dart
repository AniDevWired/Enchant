import 'package:enchant/constants/colors.dart';
import 'package:enchant/utils/appbar.dart';
import 'package:enchant/utils/button.dart';
import 'package:enchant/utils/textfield.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class Disenchant extends StatefulWidget {
  const new({super.key});

  @override
  State<Disenchant> createState() => _DisenchantState();
}

class _DisenchantState extends State<Disenchant> {
  final _controller = TextEditingController();
  String newStr1 = "";

  // Define Minecraft Enchantment Mapping
  final Map<String, String> enchantment = {
    'ᔑ': 'a',
    'ʖ': 'b',
    'ᓵ': 'c',
    '↸': 'd',
    'ᒷ': 'e',
    '⎓': 'f',
    '⊣': 'g',
    '⍑': 'h',
    '╎': 'i',
    '⋮': 'j',
    'ꖌ': 'k',
    'ꖎ': 'l',
    'ᒲ': 'm',
    'ℸ': 'n',
    '⌑': 'o',
    '⊍': 'p',
    '‽': 'q',
    'ᑑ': 'r',
    '∷': 's',
    '⍊': 't',
    '∴': 'u',
    '▾': 'v',
    '∵': 'w',
    'ᙹ': 'x',
    'ꘘ': 'y',
    'ᙑ': 'z',
  };

  // get new string
  String getStr() {
    String newStr = "";
    String text = _controller.text.toString();
    for(int i = 0; i < text.length; i++) {
      if(enchantment.containsKey(text[i])) {
        String? str = enchantment[text[i]];
        newStr += str == "null" ? "" : str!;
      } else {
        newStr += text[i];
      }
    }
    return newStr;
  }

  // paste from clipboard function
  void pasteText() async {
    // get data
    ClipboardData? data = await Clipboard.getData('text/plain');
    if(data != null) {
      _controller.text = data.text?? "";
    }

    setState(() {
      newStr1 = getStr();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyCustomAppbar(title: "DISENCHANT LANG"),
      backgroundColor: background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Minecraft Text Area
              MyCustomTextField(
                hintText: "Minecraft text",
                obscureText: false,
                controller: _controller,
                enableSuggestions: true,
                readOnly: true,
              ),

              const SizedBox(height: 20),

              // Lable
              const Text(
                "Disenchantment Text Appears Here",
                style: TextStyle(color: primary, fontSize: 16),
              ),
              Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  border: Border.all(color: primary),
                  color: secondary,
                ),
                child: Text(newStr1)
              ),

              const SizedBox(height: 20),

              // Paste from ClipBoard
              MyCustomButton(
                text: "Paste FROM Clipboard",
                onTap: pasteText,
              ),

              const SizedBox(height: 20,),

              // Clear Disenchant Text Field
              MyCustomButton(
                text: "Clear",
                onTap: () {
                  setState(() {
                    _controller.text = "";
                    newStr1 = "";
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
